# sales_management_application

A new Flutter project.

## Getting Started

Sales Management Application

A Flutter-based Sales Management Application for managing Customers, Products, and Sales Invoices with a reporting module.

Project Setup Instructions

1. Prerequisites

Flutter SDK ≥ 3.0

Node.js ≥ 18

MySQL Server

Android Studio / VS Code

2. Clone Project
   will provide zip file
   cd sales_management_application

3. Install Flutter Packages
   flutter pub get

4. Backend Setup

Navigate to the backend folder:

cd backend

Install Node.js dependencies:

npm install

Create .env file and configure your MySQL credentials:

DB_HOST=localhost
DB_USER=root
DB_PASSWORD=yourpassword
DB_NAME=sales_management
PORT=5000

Run the backend server:

npm start

The backend API will run at http://localhost:5000/api.

5. Database Setup

Import the database schema provided (tables: CustomerMaster, ProductMaster, InvoiceMaster, InvoiceDetails).

Sample queries to check data:

SELECT _ FROM CustomerMaster;
SELECT _ FROM ProductMaster;
SELECT _ FROM InvoiceMaster;
SELECT _ FROM InvoiceDetails;

6. Flutter App

Open project in VS Code / Android Studio.

Connect your device or emulator.

Run:

flutter run

Package Dependencies

State Management: Bloc ( Requirement By Provided Document)

Date Formatting: intl

HTTP & API Calls: Custom ApiNetworkingLayer

UI: Flutter Material Components

Custom Widgets:

CustomElevatedButton

Custom Dropdowns & DatePicker

State Management Choice

Bloc/Cubit pattern is used for predictable state management.

Separate Cubits for:

InvoiceCubit – fetch invoice number

CustomerModelCubit – fetch customers

ProductCubit – fetch products

SaveInvoiceCubit – save invoice

SalesReportCubit – fetch sales report

API Endpoints Used
Module Method Endpoint Description
Invoice GET /api/new-invoice Fetch new invoice number & date
Customer Master GET /api/customers Fetch all customers
Product Master GET /api/products Fetch all products
Save Invoice POST /api/save-invoice Save invoice with products and total amount
Sales Report GET /api/sales-report?startDate=yyyy-MM-dd&endDate=yyyy-MM-dd Fetch sales report between dates

Sample POST Body for Save Invoice:

{
"invoiceNumber": "INV-0001",
"date": "2025-09-06",
"customerId": 1,
"totalAmount": 4200.00,
"products": [
{
"productId": 1,
"quantity": 2,
"price": 1300
}
]
}

Notes

All forms validate required fields before sending API requests.

Total Amount is dynamically calculated based on selected product quantities.

Sales Report supports date range selection.
