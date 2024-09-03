import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kernel_camp/theme/assets.dart';

class AlbumsPage extends StatelessWidget {

  const AlbumsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _AlbumsScaffold();
  }
}

class _AlbumsScaffold extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('albumsJourney_albums_title'.tr()),
        centerTitle: false
      ),
      body: _AlbumsList()
    );
  }
}

class _AlbumsList extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: 5,
          itemBuilder: (BuildContext context, int index) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text("2020",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600)
                 ),
                GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8.0,
                    mainAxisSpacing: 8.0,
                  ),
                  itemCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return _AlbumCard();
                    },
                ),
               const Divider(height: 1),
               const SizedBox(height: 10,)
              ],
            );
            },
        );
  }
}

class _AlbumCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          elevation: 1,
          child: SvgPicture.asset(
            Assets.appLogoRectangle,
            height: 110,
            // width: 100,
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child:Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  "Go Goa Gone!",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w400)
              ),
              Text(
                  "March 6",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w400)
              ),
            ],
          )
        )
      ],
    );
  }
}


