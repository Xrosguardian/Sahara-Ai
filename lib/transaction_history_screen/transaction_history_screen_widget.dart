import '/components/filter_chip_widget.dart';
import '/components/text_field_widget.dart';
import '/components/transaction_item_widget.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'transaction_history_screen_model.dart';
export 'transaction_history_screen_model.dart';

class TransactionHistoryScreenWidget extends StatefulWidget {
  const TransactionHistoryScreenWidget({
    super.key,
    required this.userId,
  });

  final String? userId;

  static String routeName = 'TransactionHistoryScreen';
  static String routePath = '/transactionHistoryScreen';

  @override
  State<TransactionHistoryScreenWidget> createState() =>
      _TransactionHistoryScreenWidgetState();
}

class _TransactionHistoryScreenWidgetState
    extends State<TransactionHistoryScreenWidget> {
  late TransactionHistoryScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TransactionHistoryScreenModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Export Feature Coming Soon!!',
                  style: TextStyle(
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                ),
                duration: Duration(milliseconds: 4000),
                backgroundColor: FlutterFlowTheme.of(context).secondary,
              ),
            );
          },
          backgroundColor: FlutterFlowTheme.of(context).primary,
          icon: Icon(
            Icons.download_rounded,
            color: FlutterFlowTheme.of(context).onPrimary,
            size: 24.0,
          ),
          elevation: 0.0,
          label: Text(
            'Export Statement',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  font: GoogleFonts.plusJakartaSans(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelLarge.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).onPrimary,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelLarge.fontStyle,
                  lineHeight: 1.2,
                ),
          ),
        ),
        body: SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  shape: BoxShape.rectangle,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                FlutterFlowIconButton(
                                  borderRadius: 8.0,
                                  buttonSize: 40.0,
                                  fillColor: Colors.transparent,
                                  icon: Icon(
                                    Icons.arrow_back_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    context.safePop();
                                  },
                                ),
                                Text(
                                  'Transactions',
                                  style: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        font: GoogleFonts.plusJakartaSans(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                        lineHeight: 1.3,
                                      ),
                                ),
                                FlutterFlowIconButton(
                                  borderRadius: 8.0,
                                  buttonSize: 40.0,
                                  fillColor: Colors.transparent,
                                  icon: Icon(
                                    Icons.search_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Search Coming Soon!!',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: wrapWithModel(
                                    model: _model.textFieldModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: TextFieldWidget(
                                      label: false,
                                      helper: false,
                                      hint: 'Search merchants or wards...',
                                      value: '',
                                      leading_icon: Icon(
                                        Icons.search_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 16.0,
                                      ),
                                      leading_icon_present: true,
                                      trailing_icon_present: false,
                                      variant: 'filled',
                                      error: false,
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Filters Coming Soon!',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 48.0,
                                    height: 48.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(12.0),
                                      shape: BoxShape.rectangle,
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                        width: 1.0,
                                      ),
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Icon(
                                      Icons.tune_rounded,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ),
                    ),
                    Container(
                      height: 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).alternate,
                        shape: BoxShape.rectangle,
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 24.0, 16.0, 24.0),
                      child: Container(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            wrapWithModel(
                              model: _model.filterChipModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: FilterChipWidget(
                                label: 'All',
                                selected: true,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.filterChipModel2,
                              updateCallback: () => safeSetState(() {}),
                              child: FilterChipWidget(
                                label: 'Zainab Ali',
                                selected: false,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.filterChipModel3,
                              updateCallback: () => safeSetState(() {}),
                              child: FilterChipWidget(
                                label: 'Umer Mansoor',
                                selected: false,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.filterChipModel4,
                              updateCallback: () => safeSetState(() {}),
                              child: FilterChipWidget(
                                label: 'Food',
                                selected: false,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.filterChipModel5,
                              updateCallback: () => safeSetState(() {}),
                              child: FilterChipWidget(
                                label: 'Medical',
                                selected: false,
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 24.0),
                child: Container(
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(24.0),
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).alternate,
                        width: 1.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Weekly Spending',
                                      style: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .override(
                                            font: GoogleFonts.plusJakartaSans(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                            lineHeight: 1.2,
                                          ),
                                    ),
                                    Text(
                                      'Rs. 18,420',
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            font: GoogleFonts.plusJakartaSans(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleLarge
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontStyle,
                                            lineHeight: 1.3,
                                          ),
                                    ),
                                  ],
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color:
                                        FlutterFlowTheme.of(context).success10,
                                    borderRadius: BorderRadius.circular(8.0),
                                    shape: BoxShape.rectangle,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        8.0, 4.0, 8.0, 4.0),
                                    child: Container(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.trending_down_rounded,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            size: 14.0,
                                          ),
                                          Text(
                                            '12%',
                                            style: FlutterFlowTheme.of(context)
                                                .labelSmall
                                                .override(
                                                  font: GoogleFonts
                                                      .plusJakartaSans(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                  lineHeight: 1.2,
                                                ),
                                          ),
                                        ].divide(SizedBox(width: 4.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: 160.0,
                              child: Container(
                                height: 160.0,
                                child: FlutterFlowBarChart(
                                  barData: [
                                    FFBarChartData(
                                      yData: ([
                                        2400.0,
                                        4200.0,
                                        1800.0,
                                        5600.0,
                                        3100.0,
                                        2100.0,
                                        4500.0
                                      ]),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                    )
                                  ],
                                  xLabels: ([
                                    'M',
                                    'T',
                                    'W',
                                    'T',
                                    'F',
                                    'S',
                                    'S'
                                  ]),
                                  barWidth: 18.0,
                                  barBorderRadius: BorderRadius.circular(4.0),
                                  groupSpace: 12.0,
                                  alignment: BarChartAlignment.spaceEvenly,
                                  chartStylingInfo: ChartStylingInfo(
                                    backgroundColor: Colors.transparent,
                                    showBorder: false,
                                  ),
                                  axisBounds: AxisBounds(
                                    minY: 0.0,
                                    maxX: 6.0,
                                    maxY: 6720.0,
                                  ),
                                  xAxisLabelInfo: AxisLabelInfo(
                                    showLabels: true,
                                    labelTextStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 10.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                          lineHeight: 1.0,
                                        ),
                                    reservedSize: 20.0,
                                  ),
                                  yAxisLabelInfo: AxisLabelInfo(
                                    reservedSize: 0.0,
                                  ),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                      child: Container(
                        child: Text(
                          'Today',
                          style: FlutterFlowTheme.of(context)
                              .labelMedium
                              .override(
                                font: GoogleFonts.plusJakartaSans(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                                lineHeight: 1.2,
                              ),
                        ),
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '2,500',
                        bg_color: Color(0xFFFCE4EC),
                        icon: Icon(
                          Icons.medical_services_rounded,
                          color: Color(0xFFE91E63),
                          size: 24.0,
                        ),
                        icon_color: Color(0xFFE91E63),
                        merchant: 'Pharmacy Plus',
                        time: '10:45 AM',
                        ward_name: 'Zainab Ali',
                        is_income: false,
                        status: 'completed',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '850',
                        bg_color: Color(0xFFE8F5E9),
                        icon: Icon(
                          Icons.directions_car_rounded,
                          color: Colors.green,
                          size: 24.0,
                        ),
                        icon_color: Colors.green,
                        merchant: 'Careem Pk',
                        time: '09:12 AM',
                        ward_name: 'Umer Mansoor',
                        is_income: false,
                        status: 'completed',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel3,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '15,000',
                        bg_color: FlutterFlowTheme.of(context).primary10,
                        icon: Icon(
                          Icons.add_to_photos_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 24.0,
                        ),
                        icon_color: FlutterFlowTheme.of(context).primary,
                        merchant: 'Top-up via Bank',
                        time: '08:00 AM',
                        ward_name: 'Wallet',
                        is_income: true,
                        status: 'completed',
                      ),
                    ),
                    Container(
                      height: 24.0,
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                      child: Container(
                        child: Text(
                          'Yesterday',
                          style: FlutterFlowTheme.of(context)
                              .labelMedium
                              .override(
                                font: GoogleFonts.plusJakartaSans(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                                lineHeight: 1.2,
                              ),
                        ),
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel4,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '4,200',
                        bg_color: Color(0xFFFFF3E0),
                        icon: Icon(
                          Icons.shopping_cart_rounded,
                          color: Colors.orange,
                          size: 24.0,
                        ),
                        icon_color: Colors.orange,
                        merchant: 'Imtiaz Supermarket',
                        time: '06:30 PM',
                        ward_name: 'Zainab Ali',
                        is_income: false,
                        status: 'completed',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel5,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '1,450',
                        bg_color: Color(0xFFFFEBEE),
                        icon: Icon(
                          Icons.fastfood_rounded,
                          color: Colors.red,
                          size: 24.0,
                        ),
                        icon_color: Colors.red,
                        merchant: 'KFC Pakistan',
                        time: '02:15 PM',
                        ward_name: 'Umer Mansoor',
                        is_income: false,
                        status: 'pending',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel6,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '2,000',
                        bg_color: FlutterFlowTheme.of(context).alternate,
                        icon: Icon(
                          Icons.atm_rounded,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          size: 24.0,
                        ),
                        icon_color: FlutterFlowTheme.of(context).secondaryText,
                        merchant: 'ATM Withdrawal',
                        time: '11:00 AM',
                        ward_name: 'Sara Khan',
                        is_income: false,
                        status: 'Failed',
                      ),
                    ),
                    Container(
                      height: 24.0,
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                      child: Container(
                        child: Text(
                          'Oct 24, 2023',
                          style: FlutterFlowTheme.of(context)
                              .labelMedium
                              .override(
                                font: GoogleFonts.plusJakartaSans(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                                lineHeight: 1.2,
                              ),
                        ),
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel7,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '5,000',
                        bg_color: Color(0xFFE0F7FA),
                        icon: Icon(
                          Icons.payments_rounded,
                          color: Color(0xFF00BCD4),
                          size: 24.0,
                        ),
                        icon_color: Color(0xFF00BCD4),
                        merchant: 'SadaPay Transfer',
                        time: '11:20 PM',
                        ward_name: 'Wallet',
                        is_income: true,
                        status: 'completed',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.transactionItemModel8,
                      updateCallback: () => safeSetState(() {}),
                      child: TransactionItemWidget(
                        amount: '3,200',
                        bg_color: Color(0xFFFFFDE7),
                        icon: Icon(
                          Icons.local_gas_station_rounded,
                          color: Color(0xFFFFC107),
                          size: 24.0,
                        ),
                        icon_color: Color(0xFFFFC107),
                        merchant: 'Shell Petrol',
                        time: '04:50 PM',
                        ward_name: 'Umer Mansoor',
                        is_income: false,
                        status: 'completed',
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 40.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
