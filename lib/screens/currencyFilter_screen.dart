// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:working_with_currencies/reusable/reusable_btn.dart';
import 'package:working_with_currencies/screens/sections/header_section.dart';
import 'package:working_with_currencies/service/currencyService.dart';

class CurrencyFilterScreen extends StatefulWidget {
  final String selectedBase;
  final String selectedTarget;
  final String selectedDate;

  const CurrencyFilterScreen({
    super.key,
    required this.selectedBase,
    required this.selectedTarget,
    required this.selectedDate,
  });

  @override
  State<CurrencyFilterScreen> createState() => _CurrencyFilterScreenState();
}

class _CurrencyFilterScreenState extends State<CurrencyFilterScreen> {
  late Future<Map<String, dynamic>> _futureCurrencies;
  final CurrencyService currencyService = CurrencyService();
  late String selectedBase = 'USD';

  @override
  void initState() {
    super.initState();
    selectedBase = widget.selectedBase.trim().toUpperCase();

    _futureCurrencies = currencyService.fetchCurrencies(
      date: widget.selectedDate,
      base: widget.selectedBase,
      target: widget.selectedTarget,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          HeaderSection(title: 'Currency Filter'),
          const SizedBox(height: 90.0),
          Expanded(
            child: FutureBuilder<Map<String, dynamic>>(
              future: _futureCurrencies,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error is: ${snapshot.error}'),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(
                    child: Text('No data available'),
                  );
                }

                final data = snapshot.data!;
                final base = data['base'];
                final date = data['date'];

                final rates = Map<String, dynamic>.from(data['rates']);
                final rateEntries = rates.entries.toList();

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Search by base',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  selectedBase = value.trim().toUpperCase();
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          ReusableBtn(
                            title: 'Search',
                            onPressed: () {
                              if (selectedBase.isEmpty || selectedBase.length != 3) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Enter a valid 3-letter currency code')),
                                );
                                return;
                              }

                              print('Sending base: $selectedBase');

                              setState(() {
                                _futureCurrencies =
                                    currencyService.fetchCurrencies(
                                      date: widget.selectedDate,
                                      base: selectedBase,
                                      target: widget.selectedTarget,
                                    );
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: rateEntries.length,
                        itemBuilder: (context, index) {
                          final currency = rateEntries[index].key;
                          final rate = rateEntries[index].value;

                          return Card(
                            elevation: 6.0,
                            child: ListTile(
                              title: Text('$base → $currency'),
                              subtitle: Text('Rate: $rate'),
                              trailing: Text(date),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){Navigator.pop(context);},
        backgroundColor: Colors.red,
        child: Icon(Icons.arrow_back, color: Colors.white),
      ),
    );
  }
}