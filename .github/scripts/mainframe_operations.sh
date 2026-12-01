#!/bin/bash

# mainframe_operations.sh

# Set up environment
export PATH=$PATH:/usr/lpp/java/J8.0_64/bin
export JAVA_HOME=/usr/lpp/java/J8.0_64
export PATH=$PATH:/usr/lpp/zowe/cli/node/bin

# Check Java availability
java -version

# Change to the cobolcheck directory
cd cobol-check || exit 1
echo "Changed to $(pwd)"
ls -al

# Make script in scripts directory executable
cd scripts || exit 1
chmod +x linux_gnucobol_run_tests
echo "Made linux_gnucobol_run_tests executable"
cd ..

# Function to run cobolcheck and copy files
run_cobolcheck() {
  program=$1
  echo "=================================================="
  echo "Running cobolcheck for $program"
  echo "=================================================="

  # Remove any previous CC##99.CBL before generating a new one
  rm -f CC##99.CBL testruns/CC##99.CBL

  # Run cobolcheck using Java directly on the JAR
  java -jar bin/cobol-check-0.2.19.jar -c config.properties -p "$program"
  echo "Cobolcheck execution completed for $program"

  # Upload generated CC##99.CBL to MVS dataset if created
  GENERATED_CBL=$(find . -name "CC##99.CBL" | head -n 1)
  if [ -n "$GENERATED_CBL" ]; then
    if zowe zos-files upload file-to-data-set "$GENERATED_CBL" "${ZOWE_USERNAME}.CBL($program)"; then
      echo "Uploaded $GENERATED_CBL to ${ZOWE_USERNAME}.CBL($program)"
    else
      echo "Failed to upload $GENERATED_CBL to ${ZOWE_USERNAME}.CBL($program)"
    fi
  else
    echo "CC##99.CBL not found for $program"
    return
  fi

  # Upload JCL file if it exists
  if [ -f "../jcl/${program}.JCL" ]; then
    if zowe zos-files upload file-to-data-set "../jcl/${program}.JCL" "${ZOWE_USERNAME}.JCL($program)"; then
      echo "Uploaded jcl/${program}.JCL to ${ZOWE_USERNAME}.JCL($program)"
      echo "Submitting ${ZOWE_USERNAME}.JCL($program)..."
      JOBID=$(zowe zos-jobs submit data-set "${ZOWE_USERNAME}.JCL($program)" --wfo --rff jobid --rft string)
      RETCODE=$(zowe zos-jobs view job-status-by-jobid "$JOBID" --rff retcode --rft string)
      echo "=================================================="
      echo "Job $JOBID ($program) finished with: $RETCODE"
      echo "=================================================="
      SPOOL_ID=$(zowe zos-jobs list spool-files-by-jobid "$JOBID" --rff id ddname --rft table | awk '$2=="SYSOUT" {print $1}' | tail -n 1)
      if [ -n "$SPOOL_ID" ]; then
        zowe zos-jobs view spool-file-by-id "$JOBID" "$SPOOL_ID"
      else
        echo "No SYSOUT spool file found for $JOBID"
      fi
    else
      echo "Failed to upload jcl/${program}.JCL to ${ZOWE_USERNAME}.JCL($program)"
    fi
  else
    echo "jcl/${program}.JCL not found"
  fi
}

# Run for each program
for program in ALPHA NUMBERS EMPPAY DEPTPAY; do
  run_cobolcheck "$program"
done

echo "Mainframe operations completed"
