#\!/bin/bash

# Push to GitHub
echo "Setting up GitHub remote..."
git remote add origin https://github.com/In2infinity/tuxedo-amd-npu-driver.git

echo "Pushing to GitHub..."
git push -u origin main

echo "Done\! Your repository is now on GitHub\!"
echo "Visit: https://github.com/In2infinity/tuxedo-amd-npu-driver"
