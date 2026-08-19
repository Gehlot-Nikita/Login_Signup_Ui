import 'package:flutter/material.dart';

import '../data/explore_features.dart';
import '../models/explore_feature.dart';
import '../widgets/explore_feature_card.dart';
import 'explore_feature_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;

  const ExploreScreen({
    super.key,
    this.onNavigate,
  });

  @override
  State<ExploreScreen> createState() =>
      _ExploreScreenState();
}

class _ExploreScreenState
    extends State<ExploreScreen> {
  final TextEditingController
      searchController =
      TextEditingController();

  String searchQuery = '';

  @override
  void initState() {
    super.initState();

    searchController.addListener(
      _onSearchChanged,
    );
  }

  void _onSearchChanged() {
    setState(() {
      searchQuery =
          searchController.text
              .trim()
              .toLowerCase();
    });
  }

  @override
  void dispose() {
    searchController
        .removeListener(
      _onSearchChanged,
    );

    searchController.dispose();

    super.dispose();
  }

  List<ExploreFeature>
      get filteredFeatures {
    if (searchQuery.isEmpty) {
      return ExploreFeatures.all;
    }

    return ExploreFeatures.all
        .where(
          (feature) =>
              feature.title
                  .toLowerCase()
                  .contains(searchQuery) ||
              feature.description
                  .toLowerCase()
                  .contains(searchQuery) ||
              feature.category
                  .toLowerCase()
                  .contains(searchQuery),
        )
        .toList();
  }

  void _openFeature(
    ExploreFeature feature,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ExploreFeatureDetailScreen(
          feature: feature,
        ),
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final features =
        filteredFeatures;

    return Scaffold(
      backgroundColor:
          Theme.of(context)
              .scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          physics:
              const BouncingScrollPhysics(),

          padding:
              const EdgeInsets.fromLTRB(
            20,
            18,
            20,
            110,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Text(
                'Explore',

                style: TextStyle(
                  fontSize: 34,

                  fontWeight:
                      FontWeight.bold,

                  color:
                      Theme.of(context)
                          .colorScheme
                          .onSurface,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Discover everything available in your app',

                style: TextStyle(
                  fontSize: 15,

                  color:
                      Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(.55),
                ),
              ),

              const SizedBox(height: 25),

              _buildSearchBox(),

              const SizedBox(height: 28),

              if (searchQuery.isEmpty) ...[
                Text(
                  'Features',

                  style: TextStyle(
                    fontSize: 21,

                    fontWeight:
                        FontWeight.bold,

                    color:
                        Theme.of(context)
                            .colorScheme
                            .onSurface,
                  ),
                ),

                const SizedBox(height: 14),
              ] else ...[
                Row(
                  children: [
                    Text(
                      'Search Results',

                      style: TextStyle(
                        fontSize: 21,

                        fontWeight:
                            FontWeight.bold,

                        color:
                            Theme.of(context)
                                .colorScheme
                                .onSurface,
                      ),
                    ),

                    const SizedBox(width: 8),

                    Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),

                      decoration:
                          BoxDecoration(
                        color:
                            const Color(
                          0xff4F46E5,
                        ).withOpacity(.10),

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: Text(
                        '${features.length}',

                        style:
                            const TextStyle(
                          color:
                              Color(
                            0xff4F46E5,
                          ),

                          fontSize: 11,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),
              ],

              if (features.isEmpty)
                _buildEmptyState()
              else
                GridView.builder(
                  shrinkWrap: true,

                  physics:
                      const NeverScrollableScrollPhysics(),

                  itemCount:
                      features.length,

                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,

                    crossAxisSpacing: 14,

                    mainAxisSpacing: 14,

                    childAspectRatio: .86,
                  ),

                  itemBuilder:
                      (context, index) {
                    final feature =
                        features[index];

                    return ExploreFeatureCard(
                      feature:
                          feature,

                      onTap: () {
                        _openFeature(
                          feature,
                        );
                      },
                    );
                  },
                ),

              if (searchQuery.isEmpty) ...[
                const SizedBox(
                  height: 30,
                ),

                _buildQuickInformation(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBox() {
    return Container(
      height: 58,

      decoration:
          BoxDecoration(
        color:
            Theme.of(context)
                .cardColor,

        borderRadius:
            BorderRadius.circular(18),

        border:
            Border.all(
          color:
              Theme.of(context)
                  .dividerColor,
        ),
      ),

      child: TextField(
        controller:
            searchController,

        textInputAction:
            TextInputAction.search,

        decoration:
            InputDecoration(
          hintText:
              'Search features...',

          hintStyle:
              TextStyle(
            color:
                Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withOpacity(.4),
          ),

          prefixIcon:
              const Icon(
            Icons.search_rounded,

            color:
                Color(0xff4F46E5),
          ),

          suffixIcon:
              searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        searchController
                            .clear();
                      },

                      icon:
                          const Icon(
                        Icons.close_rounded,
                      ),
                    )
                  : null,

          border:
              InputBorder.none,

          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 17,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 40,
      ),

      decoration:
          BoxDecoration(
        color:
            Theme.of(context)
                .cardColor,

        borderRadius:
            BorderRadius.circular(24),

        border:
            Border.all(
          color:
              Theme.of(context)
                  .dividerColor,
        ),
      ),

      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,

            size: 55,

            color:
                Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withOpacity(.35),
          ),

          const SizedBox(height: 15),

          Text(
            'No feature found',

            style:
                const TextStyle(
              fontSize: 18,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Try searching for Profile, Security or Settings.',

            textAlign:
                TextAlign.center,

            style: TextStyle(
              fontSize: 13,

              color:
                  Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withOpacity(.55),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickInformation() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          'Quick Information',

          style: TextStyle(
            fontSize: 21,

            fontWeight:
                FontWeight.bold,

            color:
                Theme.of(context)
                    .colorScheme
                    .onSurface,
          ),
        ),

        const SizedBox(height: 14),

        Container(
          width: double.infinity,

          padding:
              const EdgeInsets.all(18),

          decoration:
              BoxDecoration(
            color:
                Theme.of(context)
                    .cardColor,

            borderRadius:
                BorderRadius.circular(22),

            border:
                Border.all(
              color:
                  Theme.of(context)
                      .dividerColor,
            ),
          ),

          child: Row(
            children: [
              Container(
                height: 52,
                width: 52,

                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xff059669,
                  ).withOpacity(.10),

                  borderRadius:
                      BorderRadius.circular(
                    16,
                  ),
                ),

                child:
                    const Icon(
                  Icons.verified_rounded,

                  color:
                      Color(0xff059669),

                  size: 27,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Text(
                      'Secure Account',

                      style:
                          const TextStyle(
                        fontSize: 15,

                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Use the Security section to manage your account protection.',

                      style: TextStyle(
                        fontSize: 12,

                        height: 1.4,

                        color:
                            Theme.of(
                          context, 
                        )
                                .colorScheme
                                .onSurface
                                .withOpacity(.55),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}