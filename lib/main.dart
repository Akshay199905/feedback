import 'package:flutter/material.dart';

void main() {
  runApp(const FoodReviewApp());
}


class FoodReviewApp extends StatelessWidget {
  const FoodReviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Canteen Review',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange.shade700),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const ReviewSubmissionScreen(),
    );
  }
}


class ReviewSubmissionScreen extends StatefulWidget {
  const ReviewSubmissionScreen({super.key});

  @override
  State<ReviewSubmissionScreen> createState() => _ReviewSubmissionScreenState();
}

class _ReviewSubmissionScreenState extends State<ReviewSubmissionScreen> {

  int _selectedRating = 0;
  String _reviewText = '';
  final TextEditingController _textController = TextEditingController();
  bool _isLoading = false;


  void _submitReview() async {
    if (_selectedRating == 0) {
      _showSnackBar('Please select a star rating first!', Colors.red);
      return;
    }

    setState(() {
      _isLoading = true;
    });


    await Future.delayed(const Duration(seconds: 2));



    setState(() {
      _isLoading = false;
    });

    _showSnackBar('Review Submitted Successfully!', Colors.green);


    _textController.clear();
    setState(() {
      _selectedRating = 0;
      _reviewText = '';
    });
  }


  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
      ),
    );
  }


  Widget _buildStarRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starValue = index + 1;
        final isSelected = starValue <= _selectedRating;

        return IconButton(
          icon: Icon(
            isSelected ? Icons.star_rounded : Icons.star_border_rounded,
            color: isSelected ? Colors.amber : Colors.grey.shade400,
            size: 40.0,
          ),
          onPressed: () {
            setState(() {
              _selectedRating = starValue;
            });
          },
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Review Canteen Food'),
        backgroundColor: Colors.orange.shade600,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'How was your recent meal?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),


            _buildStarRating(),

            const SizedBox(height: 8),
            Text(
              _selectedRating > 0
                  ? 'You rated: $_selectedRating out of 5'
                  : 'Tap a star to rate!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 32),


            TextField(
              controller: _textController,
              onChanged: (value) {
                _reviewText = value;
              },
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Share your detailed feedback (optional)',
                hintText: 'What did you like or what can be improved?',
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.orange.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.orange.shade700, width: 2.0),
                ),
              ),
            ),
            const SizedBox(height: 32),


            ElevatedButton(
              onPressed: _isLoading ? null : _submitReview,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                elevation: 5,
              ),
              child: _isLoading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3.0,
                ),
              )
                  : const Text(
                'Post Review',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 16),
            if (!_isLoading)
              Text(
                'Your review helps improve the canteen!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

