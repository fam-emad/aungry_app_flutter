import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

 

class ToppingCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final VoidCallback onAdd;
  final bool isSelected; 

  const ToppingCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.onAdd,
    this.isSelected = false,  
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onAdd,  
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // الخلفية
          Container(
            height: 80,
            width: 110,
            decoration: BoxDecoration(
              color: const Color(0xff3C2F2F),
              borderRadius: BorderRadius.circular(24), 
              border: isSelected ? Border.all(color: Colors.green, width: 2) : null,
            ),
          ),
          
          // الصورة
          Positioned(
            top: -40,
            right: -5,
            left: -5,
            child: SizedBox(
              height: 80,
              width: 70,
              child: Card(
                elevation: isSelected ? 8 : 2,  
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Image.network(imageUrl, fit: BoxFit.contain),
              ),
            ),
          ),
      
          Positioned(
            right: 0,
            left: 8,
            bottom: 0,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                   
                  CircleAvatar(
                    radius: 10,
                    backgroundColor: isSelected ? Colors.green : Colors.red,
                    child: Icon(
                      isSelected ? Icons.check : Icons.add, 
                      color: Colors.white, 
                      size: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
