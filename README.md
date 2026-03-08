# Task Manager CLI

A simple command-line task manager written in Dart.
This project allows you to create, edit, complete, and delete tasks directly from the terminal.

Features

Create tasks with a title, description

View all tasks

Mark tasks as completed

Edit task fields

Delete tasks

Persistent storage using a JSON file

How It Works

Tasks are stored in a tasks.json file.
When the program starts, it loads the tasks from the file.
Every change (create, edit, delete) updates the file so that tasks persist between runs.

Project Structure
.
├── cli.dart
├── task_manager_class.dart
├── functions.dart
└── tasks.json

cli.dart – Entry point and CLI loop

task_manager_class.dart – TaskManager logic and task handling

functions.dart – Helper functions for user input and menus

tasks.json – File used to store tasks

Running the Program

Make sure Dart is installed, then run:

dart run cli.dart
Example Task
Title: Buy groceries
Description: Milk, bread, eggs
Completed: false
Purpose

This project was created to practice:

Dart basics

Classes and objects

File handling

JSON serialization

Building CLI applications
