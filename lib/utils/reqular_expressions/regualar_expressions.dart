RegExp sqlInjections = RegExp(r'^[a-zA-Z0-9\s\.,\-_]+$');
RegExp passwordSqlInjections = RegExp(r'^[a-zA-Z0-9\s\.,!@#£$%^&*\-_]+$');
RegExp denyZero = RegExp(r'^0+');
RegExp upperCase = RegExp(r'[A-Z]');
RegExp lowerCase = RegExp(r'[a-z]');
RegExp numberCase = RegExp(r'[0-9]');
RegExp specialCharacter = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
