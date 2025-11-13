import 'package:flutter/material.dart';

class ProfileRow extends StatelessWidget {
  final String profileImagePath;
  final String name;
  final String location;

  const ProfileRow({
    super.key,
    required this.profileImagePath,
    required this.name,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    const double followButtonWidth = 85;
    const double followButtonHeight = 37;
    const Color followGreen = Color(0xFF129575);

    return Row(
      children: [
        ClipOval(
          child: profileImagePath.isEmpty
              ? Image.asset(
            "assets/images/profile2.png",
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          )
              : Image.network(
            profileImagePath,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),


        SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name.isEmpty ? "John Doe" : name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 2),

              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: Colors.grey),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      location.isEmpty ? "Unknown location" : location,
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        SizedBox(width: 8),

        SizedBox(
          width: followButtonWidth,
          height: followButtonHeight,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: followGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.zero,
              elevation: 0,
            ),
            child: Text(
              "Follow",
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
