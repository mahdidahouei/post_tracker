import 'package:logger/logger.dart';

final logger = Logger(
  // filter: DevelopmentFilter(), // use for production
  filter: ProductionFilter(), // use for debugging release output (development)
  printer: PrettyPrinter(
    printTime: true,
    stackTraceBeginIndex: 3,
    printEmojis: false,
  ),
  output: null,
);
