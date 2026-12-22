import 'package:farmassist/data/farm/helper/constants.dart';
import 'package:farmassist/data/farm/models/News.dart';
import 'package:http/http.dart';

class NewsApiProvider {
  final Client client = Client();
  final _apiKey = Constant.newsApiKey;

  Future<List<Article>> fetchNewsList({String category = ''}) async {
    final uri = Uri.parse(
      '${Constant.baseUrl}${Constant.topHeadLine}?country=my&apiKey=$_apiKey&category=$category',
    );
    try {
      final response = await client.get(uri).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        final articles = NewsApiResonse.fromRawJson(response.body).articles;
        if (articles != null && articles.isNotEmpty) {
          return articles;
        }
      }
    } catch (_) {
      // Fall back to sample news on localhost/CORS/offline.
    }
    return _sampleArticles();
  }

  List<Article> _sampleArticles() {
    final now = DateTime.now();
    return [
      Article(
        source: Source(name: 'Farmassist Local'),
        author: 'Agri Research Desk',
        title: 'Smart Irrigation Cuts Farm Water Usage by 30%',
        description:
            'New soil moisture sensor deployments help smallholders irrigate only when needed, improving yield and conserving water.',
        content:
            'Deploying affordable IoT soil moisture sensors paired with automated alerts allows farmers to optimize irrigation schedules.',
        url: 'https://example.com/smart-irrigation',
        urlToImage: null,
        publishedAt: now.subtract(const Duration(hours: 3)),
      ),
      Article(
        source: Source(name: 'AgriTech Daily'),
        author: 'Field Insights',
        title: 'Early Detection of Tomato Leaf Mold Using Edge AI',
        description:
            'On-device TensorFlow Lite models enable offline diagnosis of fungal infections before outbreaks spread across greenhouses.',
        content:
            'Mobile vision models trained on curated PlantVillage subsets allow rapid field checks even without cellular coverage.',
        url: 'https://example.com/edge-ai-tomato',
        urlToImage: null,
        publishedAt: now.subtract(const Duration(days: 1)),
      ),
      Article(
        source: Source(name: 'Precision Farming'),
        author: 'Soil Science Team',
        title: 'Maintaining Optimal Soil pH for Corn and Potato Crops',
        description:
            'Monitoring pH and salinity trends across the planting season prevents nutrient lockup and improves harvest consistency.',
        content:
            'Regular readings stored in time-series charts make it easy to spot gradual soil acidity shifts early.',
        url: 'https://example.com/soil-ph',
        urlToImage: null,
        publishedAt: now.subtract(const Duration(days: 2)),
      ),
    ];
  }
}
