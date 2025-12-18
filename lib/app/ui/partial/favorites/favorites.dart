import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/partial/favorites/favorites.presenter.dart';
import 'package:mi_pichanga/app/ui/partial/favorites/favorites.view.dart';
import 'package:mi_pichanga/app/ui/row/favorite_field_detail/favorite_field_detail.row.dart';
import 'package:mi_pichanga/app/ui/view/field_favorite_detail/field_favorite_detail.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';
import 'package:mi_pichanga/domain/repository/rating.repository.dart';
import 'package:mi_pichanga/main.dart';

class FavoritesPartial extends StatefulWidget {
  int index;

  FavoritesPartial({this.index});

  @override
  _FavoritesPartialState createState() => _FavoritesPartialState();
}

class _FavoritesPartialState extends State<FavoritesPartial>
    implements FavoritesView {
  List<FieldResponse> _fieldListResponse;
  FavoritesPresenter _favoritesPresenter;

  @override
  void initState() {
    super.initState();
    _fieldListResponse = [];

    _favoritesPresenter =
        FavoritesPresenter(fieldRepository: FieldRepository(), ratingRepository: RatingRepository());
    _favoritesPresenter.view = this;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.index == 4) {
      _favoritesPresenter.listFavoriteFields();
    }
  }

  @override
  void didUpdateWidget(covariant FavoritesPartial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index == 4) {
      _favoritesPresenter.listFavoriteFields();
    }
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
        body: Scaffold(
      backgroundColor: ColorsApp.ultraLightPurple,
      body: SafeArea(
          child: ListView.builder(
              itemCount: _fieldListResponse.length,
              itemBuilder: (BuildContext context, int index) {

                final item = _fieldListResponse[index].name;

                return Dismissible(
                  // Each Dismissible must contain a Key. Keys allow Flutter to
                  // uniquely identify widgets.
                    key: Key(item),
                    confirmDismiss: (_) {
                      return _favoritesPresenter.makeNoFavoriteBool(_fieldListResponse[index].id);
                    },
                    //Direction swipe
                    direction: DismissDirection.endToStart,
                    // Provide a function that tells the app
                    // what to do after an item has been swiped away.
                    onDismissed: (direction) {
                      // Remove the item from the data source.
                      setState(() {
                        _fieldListResponse.removeAt(index);
                      });

                      // Then show a snackbar.
                      //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$item dismissed")));
                      Scaffold.of(context).showSnackBar(SnackBar(content: Text("$item eliminada de la lista de canchas favoritas")));
                    },
                    // Show a red background as the item is swiped away.
                    background: Container(
                      padding: EdgeInsets.only(right: 20.0),
                      alignment: Alignment.centerRight,
                      color: Colors.red,
                      child: Text(
                        Strings.delete,
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  child: GestureDetector(
                    child: FavoriteFieldDetailRow(
                        field: _fieldListResponse[index],
                        isDetail: false,
                        isFavorite: true,
                        delegate: null),
                    onTap: () {
                      Navigator.push(
                          context,
                          FieldFavoriteDetailPage.route(
                              _fieldListResponse[index]));
                    },
                  )
                );
              })
      ),
    ));
  }

  @override
  hideLoading() {}

  @override
  onError(String message) {
    DialogHelper.exit(context, Strings.slFavoriteFields, message);
  }

  @override
  onFavoriteList(List<FieldResponse> fieldListResponse) {
    setState(() {
      _fieldListResponse = fieldListResponse;
    });
  }

  @override
  showLoading() {}

  @override
  onNoContent() async {
    var result =
        await DialogHelper.exit(context, Strings.error, Strings.sessionExpired);
    if (result == true) {
      MiPichanga.logout(context);
    }
  }
}
