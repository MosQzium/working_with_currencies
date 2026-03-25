// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:working_with_currencies/constants/constants.dart';
import 'package:working_with_currencies/reusable/alert_dialog.dart';
import 'package:working_with_currencies/screens/currencyFilter_screen.dart';
import 'package:working_with_currencies/screens/sections/footer_section.dart';
import 'package:working_with_currencies/screens/sections/header_section.dart';
import 'package:working_with_currencies/service/currencyService.dart';

class CurrencyConvertScreen extends StatefulWidget {
  const CurrencyConvertScreen({super.key});

  @override
  State<CurrencyConvertScreen> createState() => _CurrencyConvertScreenState();
}

class _CurrencyConvertScreenState extends State<CurrencyConvertScreen> {

  late Future<Map<String, dynamic>> _futureCurrencies;
  CurrencyService currencyService = CurrencyService();

  late List<String> allBases;
  late List<String> allTargets;

  late String selectedBase;
  late String selectedDate;
  late String selectedTarget;
  late double targetValue;


  @override
  void initState() {
    super.initState();
    allTargets = ['EUR', 'JPY', 'GBP', 'AUD', 'CAD', 'CHF', 'CNY', 'HKD', 'NZD', 'RUB'];
    allBases = ['USD', 'EUR', 'JPY', 'GBP', 'AUD', 'CAD', 'CHF', 'CNY', 'HKD', 'NZD', 'RUB'];
    selectedBase = 'USD';
    selectedTarget = 'EUR';
    selectedDate = 'latest';
    targetValue = 0.0;

    _futureCurrencies = currencyService.fetchCurrencies(
        date: selectedDate,
        base: selectedBase,
        target: selectedTarget,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          HeaderSection(title: 'Currency Convert'),
          SizedBox(height: 120.0),
          FutureBuilder<Map<String, dynamic>>(
              future: _futureCurrencies,
              builder: (context, snapshot){
                if(snapshot.connectionState == ConnectionState.waiting){
                  return Center(child: CircularProgressIndicator(),);
                }
                if(snapshot.hasError){
                  return Text('Error is: ${snapshot.error}');
                }
                if(!snapshot.hasData){
                  return Text('No data available');
                }

                final data = snapshot.data!;
                final snapshotBase = data['base'];
                final snapshotDate = data['date'];
                final snapshotRates = data['rates'].keys.first;
                final snapshotValues = data['rates'].values.first;
                targetValue = snapshotValues;



                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DropdownButton<String>(
                          value: selectedBase,
                        items: allBases.map((element){
                          return DropdownMenuItem<String>(
                            value: element,
                            child: Text(element),
                          );
                        }).toList(),
                        onChanged: (value){
                            setState(() {
                              selectedBase = value!;
                              if (selectedBase == selectedTarget) {
                                return;
                              } else {
                                _futureCurrencies = currencyService.fetchCurrencies(
                                    date: selectedDate,
                                    base: selectedBase,
                                    target: selectedTarget);
                              }

                            });
                        }
                       ),
                        SizedBox(width: 140.0),
                        DropdownButton<String>(
                            value: selectedTarget,
                            items: allTargets.map((element) {
                              return DropdownMenuItem<String>(
                                value: element,
                                child: Text(element),
                              );
                            }).toList(),
                            onChanged: (value){
                              setState(() {
                                selectedTarget = value!;
                                if(selectedTarget == selectedBase){
                                  return;
                                } else {
                                  _futureCurrencies = currencyService.fetchCurrencies(
                                      date: selectedDate,
                                      base: selectedBase,
                                      target: selectedTarget);
                                }
                                });
                            }
                        ),
                      ],
                    ),
                    Container(
                      decoration: kMainThemeBoxDecoration,
                      child: Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Column(
                          children: [
                            Text(
                                '$snapshotBase: $snapshotRates = $snapshotValues',
                                style: kMainThemeTextStyle.copyWith(fontSize: 16.0),
                            ),
                            Text('$snapshotDate'),
                          ],
                        ),
                      ),
                    )

                  ],
                );
              }),
          SizedBox(height: 280.0),
          FooterSection(
            sortByDate: () async {
              final date = await dateCurrencyDialog(context);
              if(date != null){
                selectedDate = date;
                setState(() {
                  _futureCurrencies = currencyService.fetchCurrencies(
                    date: selectedDate,
                    base: selectedBase,
                    target: selectedTarget,
                  );
                });
              }
            },
            sortByBase: () { 
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => CurrencyFilterScreen(
                selectedBase: selectedBase,
                selectedTarget: selectedTarget,
                selectedDate: selectedDate,
                )));
            },

            dateTitle: 'Sort by date',
            baseTitle: 'Sort by base',
          ),
        ],
      ),
    );
  }
}
