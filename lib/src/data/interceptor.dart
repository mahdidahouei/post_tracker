import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../logger.dart';

String getPrettyJSONString(jsonObject) {
  const encoder = JsonEncoder.withIndent("  ");
  return encoder.convert(jsonObject);
}

const ignoreLoggingResponse = "ignore-logging-response";

class MyInterceptor extends Interceptor {
  MyInterceptor();

  bool ignoreIfNeeded(DioException err, ErrorInterceptorHandler handler) {
    final ignoringApis = [
      "/api/Global/restaurant_view",
    ];

    final absolutePath = err.requestOptions.path;
    if (absolutePath.contains("?")) {
      // to delete query parameters
      final questionMarkIndex = absolutePath.indexOf("?");
      final path = err.requestOptions.path.substring(0, questionMarkIndex);

      if (ignoringApis.contains(path)) {
        handler.resolve(Response(
          requestOptions: err.requestOptions,
          statusCode: 200,
          data: {},
        ));

        logger.i("ignored $path error");

        return true;
      }
    }

    return false;
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final isIgnored = ignoreIfNeeded(err, handler);

    if (isIgnored) {
      return;
    }

    logger.e(
      "${err.message}\nStatusCode=${err.response?.statusCode}\nPath=\"${err.requestOptions.path}\"\nMethod=${err.requestOptions.method}\nResponse:\n${err.response?.data}",
    );
    handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final bool? ignoreLog =
        response.requestOptions.extra[ignoreLoggingResponse];

    if (!(ignoreLog ?? false)) {
      logger.i(
          "Response for ${response.requestOptions.method} \"${response.requestOptions.path}\":\n${getPrettyJSONString(response.data)}");
    }
    handler.next(response);
  }

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    options.receiveDataWhenStatusError = true;

    // options.headers
    //     .removeWhere((key, value) => key == HttpHeaders.contentTypeHeader);
    options.headers.addAll({
      HttpHeaders.userAgentHeader:
          "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.0.0 Safari/537.36",
    });

    logger.w(
        """Request\nURL:${options.uri.host}\nPath: "${options.path}"${options.headers.isNotEmpty ? "\nMethod: ${options.method}\nHeaders:\n${getPrettyJSONString(options.headers)}" : ""}${options.data != null ? "\nBody:\n${options.data is FormData ? options.data : getPrettyJSONString(options.data)} " : ""}""");

    handler.next(options);
  }
}
