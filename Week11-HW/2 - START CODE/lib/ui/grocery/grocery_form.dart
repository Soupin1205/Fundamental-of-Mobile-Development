import 'package:flutter/material.dart';

import '../../models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  String quantityText = '';

  int get quantity => int.tryParse(quantityText) ?? 0;

  bool get isQuantityValid => quantity >= 5 && quantity <= 10;
  void onQuantityChanged(String newValue) {
    setState(() {
      quantityText = newValue;
    });
  }

  // TODO Task 2.2 : add the selected category state
  GroceryCategory selectedCategory = GroceryCategory.vegetables;
  void onCategoryChanged(GroceryCategory? newCategory) {
    if (newCategory == null) {
      return;
    }

    setState(() {
      selectedCategory = newCategory;
    });
  }

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => itenName.isNotEmpty && isQuantityValid;

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
    Grocery newGrocery = Grocery(
      name: itenName,
      quantity: quantity,
      category: selectedCategory,
    );

    Navigator.pop(context, newGrocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            decoration: const InputDecoration(labelText: 'Quantity'),
            keyboardType: TextInputType.number,
            onChanged: onQuantityChanged,
          ),
          if (quantityText.isNotEmpty)
            Text(
              isQuantityValid ? 'Valid' : 'Quantity must be between 5 and 10',
              style: TextStyle(
                color: isQuantityValid ? Colors.green : Colors.red,
              ),
            ),
          // TODO Task 2.2 : add the category DropdownButton
          DropdownButtonFormField<GroceryCategory>(
            initialValue: selectedCategory,
            decoration: const InputDecoration(labelText: 'Category'),
            items: GroceryCategory.values.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(category.label),
              );
            }).toList(),
            onChanged: onCategoryChanged,
          ),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              // ElevatedButton(onPressed: onCreate, child: Text("Create")),
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: const Text('Create'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
