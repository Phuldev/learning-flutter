import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentStep = 0;

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() => _currentStep += 1);
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stepper(
      type: StepperType.vertical, // Change to StepperType.horizontal if needed
      currentStep: _currentStep,
      onStepContinue: _nextStep,
      onStepCancel: _previousStep,
      onStepTapped: (step) => setState(() => _currentStep = step),
      steps: [
        Step(
          title: const Text('Personal Info'),
          content: Column(
            children: const [
              TextField(
                decoration: InputDecoration(labelText: 'Enter your full name'),
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Enter your email'),
              ),
            ],
          ),
          isActive: _currentStep >= 0,
          state: _currentStep >= 0 ? StepState.complete : StepState.disabled,
        ),
        Step(
          title: const Text('Address Info'),
          content: Column(
            children: const [
              TextField(
                decoration: InputDecoration(labelText: 'Enter your address'),
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Enter your city'),
              ),
            ],
          ),
          isActive: _currentStep >= 1,
          state: _currentStep >= 1 ? StepState.complete : StepState.disabled,
        ),
        Step(
          title: const Text('Confirmation'),
          content: const Text('Review your details and click finish.'),
          isActive: _currentStep >= 2,
          state: _currentStep >= 2 ? StepState.complete : StepState.disabled,
        ),
      ],
    );
  }
}
