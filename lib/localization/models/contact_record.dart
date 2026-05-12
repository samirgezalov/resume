part of '../localization.dart';

/// Record for contact information that doesn't need translation
typedef ContactRecord = ({
  String phone,
  String email,
  String github,
  String linkedin,
});

/// Static contact data
const ContactRecord contactData = (
  phone: '+994 50 123 45 67',
  email: 'samir.gezalov@example.com',
  github: 'github.com/samirgezalov',
  linkedin: 'linkedin.com/in/samirgezalov',
);
