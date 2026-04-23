import 'package:flutter_bloc/flutter_bloc.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';
import '../models/stock_model.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(WatchlistInitial()) {
    on<LoadWatchlistData>(_onLoadWatchlistData);
    on<ReorderWatchlist>(_onReorderWatchlist);
  }

  void _onLoadWatchlistData(
    LoadWatchlistData event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(WatchlistLoading());

    await Future.delayed(const Duration(milliseconds: 800));

    final dummyData = [
      const Stock(
        id: '1',
        symbol: 'RELIANCE',
        exchange: 'NSE | EQ',
        price: 1374.10,
        change: -4.40,
        changePercentage: -0.32,
      ),
      const Stock(
        id: '2',
        symbol: 'HDFCBANK',
        exchange: 'NSE | EQ',
        price: 966.85,
        change: 0.85,
        changePercentage: 0.09,
      ),
      const Stock(
        id: '3',
        symbol: 'ASIANPAINT',
        exchange: 'NSE | EQ',
        price: 2537.40,
        change: 6.60,
        changePercentage: 0.26,
      ),
      const Stock(
        id: '4',
        symbol: 'NIFTY IT',
        exchange: 'IDX',
        price: 35187.30,
        change: 876.86,
        changePercentage: 2.56,
      ),
    ];

    emit(WatchlistLoaded(stocks: dummyData));
  }

  void _onReorderWatchlist(
    ReorderWatchlist event,
    Emitter<WatchlistState> emit,
  ) {
    if (state is! WatchlistLoaded) return;

    final currentState = state as WatchlistLoaded;

    final updatedList = List<Stock>.from(currentState.stocks);

    int newIdx = event.newIndex;
    int oldIdx = event.oldIndex;

    if (newIdx > oldIdx) {
      newIdx -= 1;
    }

    final Stock movedStock = updatedList.removeAt(oldIdx);
    updatedList.insert(newIdx, movedStock);

    emit(WatchlistLoaded(stocks: updatedList));
  }
}
