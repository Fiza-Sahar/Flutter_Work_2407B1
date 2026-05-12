import 'package:flutter/material.dart';

class MyTable extends StatelessWidget {
  const MyTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: DataTable(
          headingTextStyle: TextStyle(fontWeight: FontWeight.bold),
          border: TableBorder.all(color: Colors.black),
          columns: [
            DataColumn(label: Text('#')),
            DataColumn(label: Text('Name')),
            DataColumn(label: Text('Age')),
            DataColumn(label: Text('City')),
          ],
          rows: [
            DataRow(
              cells: [
                DataCell(Text("1")),
                DataCell(Text("Ali")),
                DataCell(Text("20")),
                DataCell(Text("Karachi")),
              ],
            ),
        
            DataRow(
              cells: [
                DataCell(Text("2")),
                DataCell(Text("Saad")),
                DataCell(Text("25")),
                DataCell(Text("Karachi")),
              ],
            ),
            DataRow(
              cells: [
                DataCell(Text("3")),
                DataCell(Text("Sara")),
                DataCell(Text("19")),
                DataCell(Text("Karachi")),
              ],
            ),
            DataRow(
              cells: [
                DataCell(Text("4")),
                DataCell(Text("Ahmed")),
                DataCell(Text("22")),
                DataCell(Text("Karachi")),
              ],
            ),
            DataRow(
              cells: [
                DataCell(Text("5")),
                DataCell(Text("Saba")),
                DataCell(Text("20")),
                DataCell(Text("Karachi")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
