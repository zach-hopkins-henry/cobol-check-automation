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

# Make cobolcheck executable
chmod +x bin/cobolcheck
echo "Made bin/cobolcheck executable"

# Make script in scripts directory executable
cd scripts || exit 1
chmod +x linux_gnucobol_run_tests
echo "Made linux_gnucobol_run_tests executable"
cd ..

# Function to run cobolcheck and copy files
run_cobolcheck() {
  program=$1
  echo "Running cobolcheck for $program"

  # Run cobolcheck, but don't exit if it fails
  ./bin/cobolcheck -p $program
  echo "Cobolcheck execution completed for $program (exceptions may have occurred)"

  # Check if CC##99.CBL was created, regardless of cobolcheck exit status
  if [ -f "CC##99.CBL" ]; then
    # Copy to the MVS dataset
    if cp 'CC##99.CBL' "//'${ZOWE_USERNAME}.CBL($program)'"; then
      echo "Copied CC##99.CBL to ${ZOWE_USERNAME}.CBL($program)"
    else
      echo "Failed to copy CC##99.CBL to ${ZOWE_USERNAME}.CBL($program)"
    fi
  else
    echo "CC##99.CBL not found for $program"
  fi

  # Upload COBOL source file if it exists
  if [ -f "../${program}.cbl" ]; then
    zowe zos-files upload file-to-data-set "../${program}.cbl" "${ZOWE_USERNAME}.CBL($program)"
    echo "Uploaded ${program}.cbl to ${ZOWE_USERNAME}.CBL($program)"
  elif [ -f "../${program}.CBL" ]; then
    zowe zos-files upload file-to-data-set "../${program}.CBL" "${ZOWE_USERNAME}.CBL($program)"
    echo "Uploaded ${program}.CBL to ${ZOWE_USERNAME}.CBL($program)"
  fi

  # Upload JCL file if it exists
  if [ -f "../${program}.JCL" ]; then
    if zowe zos-files upload file-to-data-set "../${program}.JCL" "${ZOWE_USERNAME}.JCL($program)"; then
      echo "Uploaded ${program}.JCL to ${ZOWE_USERNAME}.JCL($program)"
    else
      echo "Failed to upload ${program}.JCL to ${ZOWE_USERNAME}.JCL($program)"
    fi
  else
    echo "${program}.JCL not found"
  fi
}

# Run for each program
for program in NUMBERS EMPPAY DEPTPAY; do
  run_cobolcheck $program
done

echo "Mainframe operations completed"
