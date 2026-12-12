# Fairness App

## About the Application

This application follows the **FairCreate methodology**, a fairness-aware synthetic data generation approach developed to address dataset imbalance and reduce bias in machine learning models.

## System Requirements

Before running the application, ensure that your system meets the following requirements:

- **Operating System:** Windows 10 or Windows 11 (64-bit).
- **Internet Connection:** A stable internet connection is required during the initial setup to download Python (if not already installed) and the necessary application packages.
- **Python:** Python 3.12.7 is installed automatically if Python is not detected on the system.
- **Web Browser:** A modern web browser such as Google Chrome, Microsoft Edge, or Firefox.
- **Permissions:** Administrator privileges may be required to install Python and the required packages.
- **Storage:** Sufficient free disk space to install Python and the application dependencies.

**Note:** The provided installation file (`install.bat`) is designed for Windows operating systems. It is not compatible with macOS or Linux.

## Getting Started

Follow the steps below to download and run the application.

**Step 1: Download the Application**

- Open the GitHub repository containing the application.
- Click the green **Code** button.
- Select **Download ZIP** from the dropdown menu.
- The application ZIP file will be downloaded to your computer.

**Step 2: Extract the ZIP File**

- Locate the downloaded ZIP file on your computer.
- Right-click the file and select **Extract All**.
- Open the extracted folder.

**Step 3: Install and Run the Application**

- Locate the file named `install.bat` inside the extracted folder.
- Double-click `install.bat` to start the installation and launch process.
- Wait while the application checks Python and installs the required packages, if necessary.
- Once the setup is complete, the application will start automatically.

**Step 4: Access and Use the Application**

- Wait until the application displays a local address in the command window. The application should open automatically in your default web browser. If it does not, copy the address displayed in the command window and paste it into the address bar of any web browser.
- Once the application opens, upload the dataset when prompted.
- A preprocessed sample dataset is provided in the **Testing Dataset** folder for testing the application.
- After uploading the dataset, select the appropriate **Target Attribute** and **Protected Attribute** from the respective dropdown menus.
- The target attribute is `Probability`. The recommended protected attributes for the provided datasets are listed below:

| Dataset | Protected Attribute |
|---|---|
| Adult | sex or race |
| COMPAS | sex or race |
| German | sex |
| Student | sex |
| Heart | age |
| Bank | age |
| Default | sex |
| MEPS15 | race |
| MEPS16 | race |

- Once the required attributes have been selected, you may proceed with the application by following the instructions provided on the screen.
  
## Important Instructions

- An active and stable internet connection is required during the initial setup to download Python and install the necessary application packages.
- The initial setup may take some time, depending on your internet connection and the packages that need to be installed.
- Keep the command window open while using the application.
- Closing the command window will stop the application.
- The application runs locally on your computer and can be accessed through your web browser using the local address displayed in the command window.
