import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';
import '../models/stock_model.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  bool _isEditMode = false;

  @override
  void initState() {
    super.initState();
    context.read<WatchlistBloc>().add(LoadWatchlistData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Watchlist 1'),
        actions: [
          IconButton(
            icon: Icon(_isEditMode ? Icons.check : Icons.edit),
            onPressed: () {
              setState(() {
                _isEditMode = !_isEditMode;
              });
            },
          ),
        ],
      ),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          if (state is WatchlistLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WatchlistLoaded) {
            return _buildWatchlist(state.stocks);
          } else if (state is WatchlistError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildWatchlist(List<Stock> stocks) {
    if (_isEditMode) {
      return ReorderableListView.builder(
        itemCount: stocks.length,
        onReorder: (oldIndex, newIndex) {
          context.read<WatchlistBloc>().add(
            ReorderWatchlist(oldIndex: oldIndex, newIndex: newIndex),
          );
        },
        itemBuilder: (context, index) {
          final stock = stocks[index];
          return ListTile(
            key: ValueKey(stock.id),
            leading: const Icon(Icons.drag_handle, color: Colors.grey),
            title: Text(
              stock.symbol,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {},
            ),
          );
        },
      );
    }


    return ListView.separated(
      itemCount: stocks.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final stock = stocks[index];
        final isPositive = stock.change >= 0;
        final color = isPositive ? Colors.green : Colors.red;

        return ListTile(
          key: ValueKey(stock.id),
          title: Text(
            stock.symbol,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            stock.exchange,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(stock.price.toStringAsFixed(2)),
              Text(
                '${stock.change > 0 ? '+' : ''}${stock.change.toStringAsFixed(2)} (${stock.changePercentage.toStringAsFixed(2)}%)',
                style: TextStyle(color: color, fontSize: 12),
              ),
            ],
          ),
        );
      },
    );
  }
}
