import "package:flutter/material.dart";

abstract class StateWidget<T> {
  Widget error(T error);

  Widget get empty;

  Widget get loading;
}
