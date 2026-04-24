class CustomValidator {
  /// Validates full name - required, min 2 chars, letters and spaces only
  static String? fullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    } else if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    } else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value.trim())) {
      return 'Name can only contain letters and spaces';
    }
    return null;
  }

  static String? email(String? value) {
    if (value!.isEmpty) {
      return ' Email address is required';
    } else if (!RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(value)) {
      return ' Please enter valid email';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 8) {
      return 'Password should be at least 8 characters long';
    } else if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must include at least one uppercase letter';
    } else if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must include at least one number';
    } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must include at least one special character';
    }
    return null;
  }

  static String? newPassword(String? value, String oldPassword) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 8) {
      return 'Password should be at least 8 characters long';
    } else if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must include at least one uppercase letter';
    } else if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must include at least one number';
    } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must include at least one special character';
    } else if (value == oldPassword) {
      return 'Old Password & New Password cannot be the same';
    }
    return null;
  }

  static String? loginPassword(String? value) {
    if (value!.isEmpty) {
      return ' Password is required';
    }

    return null;
  }

  static String? confirmPassword(String? value, String oldPassword) {
    if (value!.isEmpty) {
      return ' Confirm Password is required';
    } else if (value.length < 8) {
      return ' Password should have minimum of 8 digits';
    } else if (value != oldPassword) {
      return ' Confirm Password is not matched';
    }
    return null;
  }

  static String? isEmpty(String? value) {
    if (value!.isEmpty) {
      return ' Field cannot be empty';
    }
    return null;
  }

  static String? isEmptyTitle(String? value) {
    if (value!.isEmpty) {
      return 'Title is required';
    }
    return null;
  }

  static String? isEmptyUserName(String? value) {
    if (value!.isEmpty) {
      return ' Username is required';
    }
    return null;
  }

  static String? isEmptyYourName(String? value) {
    if (value!.isEmpty) {
      return 'Full name is required';
    }
    return null;
  }

  static String? number(String? value) {
    if (value!.isEmpty) {
      return ' Phone Number is required';
    } else if (value.length < 6) {
      return 'Phone number should be at least 6 digits';
    }
    return null;
  }

  static String? lessThen2(String? value) {
    return (value!.length < 2) ? ' Enter more than 1 characters' : null;
  }

  static String? lessThen3(String? value) {
    return (value!.length < 3) ? ' Enter more than 2 characters' : null;
  }

  static String? lessThen4(String? value) {
    return (value!.length < 4) ? ' Enter more than 3 characters' : null;
  }

  static String? lessThen5(String? value) {
    return (value!.length < 5) ? ' Enter more than 4 characters' : null;
  }

  static String? greaterThen(String? input, double compareWith) {
    return (double.parse(input ?? '0') < compareWith)
        ? ' New input must be greater'
        : null;
  }

  static String? returnNull(String? value) => null;

  // ── Location validators ──

  static String? locationName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Location name is required';
    } else if (value.trim().length < 2) {
      return 'Location name must be at least 2 characters';
    }
    return null;
  }

  static String? address(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address is required';
    }
    return null;
  }

  static String? pricePerHour(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Price per hour is required';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'Please enter a valid price';
    }
    return null;
  }
}
