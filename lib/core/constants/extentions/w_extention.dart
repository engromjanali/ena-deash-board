import 'package:deash_board/core/constants/my_dimention.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// padding extension
extension PaddingExtension on Widget {
  Widget padAll({double? val}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: val?.r ?? MyDimension.padAll,
        horizontal: val?.w ?? MyDimension.padAll,
      ),
      child: this,
    );
  }

  Widget padX({double? val}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: val?.w ?? MyDimension.padX),
      child: this,
    );
  }

  Widget padY({double? val}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MyDimension.getVal(val?.h) ?? MyDimension.padY,
      ),
      child: this,
    );
  }

  Widget padOT({double? val}) {
    return Padding(
      padding: EdgeInsets.only(
        top: MyDimension.getVal(val?.h) ?? MyDimension.padT,
      ),
      child: this,
    );
  }

  Widget padOL({double? val}) {
    return Padding(
      padding: EdgeInsets.only(left: val?.w ?? MyDimension.padL),
      child: this,
    );
  }

  Widget padOR({double? val}) {
    return Padding(
      padding: EdgeInsets.only(right: val?.w ?? MyDimension.padR),
      child: this,
    );
  }

  Widget padOB({double? val}) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MyDimension.getVal(val?.h) ?? MyDimension.padB,
      ),
      child: this,
    );
  }
}

Widget spaceX({double? val}) {
  return SizedBox(width: val?.w ?? MyDimension.spaceX);
}

Widget spaceY({double? val}) {
  return SizedBox(
    height: MyDimension.getVal(val?.h) ?? MyDimension.spaceY,
  );
}

extension WidgetSliverBox on Widget {
  Widget get asSliverBox => SliverToBoxAdapter(child: this);
}
