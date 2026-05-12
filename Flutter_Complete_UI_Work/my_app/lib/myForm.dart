import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:form_field_validator/form_field_validator.dart';

class myForm extends StatelessWidget {
  // const myForm({super.key});
  GlobalKey<FormState> _FormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        child: Padding(
          padding: EdgeInsets.all(50),
          child: Form(
            key: _FormKey,

            child: Column(
              children: [
                TextFormField(
                  maxLength: 6,
                  maxLengthEnforcement: MaxLengthEnforcement.none,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    hintText: "First Name",
                    labelText: "Enter your first name",
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: MultiValidator([
                    RequiredValidator(errorText: 'required*'),
                  ]),
                ),
                SizedBox(height: 10),
                TextFormField(
                  maxLength: 6,
                  maxLengthEnforcement: MaxLengthEnforcement.none,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    hintText: "Last Name",
                    labelText: "Enter your last name",
                    prefixIcon: Icon(Icons.person),
                  ),

                  validator: MultiValidator([
                    RequiredValidator(errorText: 'required*'),
                  ]),
                ),
                SizedBox(height: 10),
                TextFormField(
                  maxLength: 30,
                  maxLengthEnforcement: MaxLengthEnforcement.none,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    hintText: "Email",
                    labelText: "Enter your email",
                    prefixIcon: Icon(Icons.email),
                  ),

                  validator: MultiValidator([
                    RequiredValidator(errorText: 'required*'),
                    EmailValidator(errorText: 'please enter your valid email'),
                  ]),
                ),
                SizedBox(height: 10),
                TextFormField(
                  maxLength: 8,
                  maxLengthEnforcement: MaxLengthEnforcement.none,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    hintText: "Password",
                    labelText: "Enter your passowrd",
                    prefixIcon: Icon(Icons.password),
                  ),
                  validator: MultiValidator([
                    RequiredValidator(errorText: 'required*'),
                  ]),
                ),

                ElevatedButton(
                  onPressed: () {
                    _FormKey.currentState?.validate();
                  },
                  child: Text('Submit'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
