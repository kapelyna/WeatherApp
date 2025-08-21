//
//  ViewController.swift
//  Weather
//
//  Created by Катерина Капля on 21.08.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet var weatherLabel: UILabel!
    @IBOutlet var getWeatherButton: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        //weatherLabel.text = "TestLabel"
        getWeatherButton.addTarget(self, action: #selector(getWeather), for: .touchUpInside)
    }
    
  @objc func getWeather() {
      let urlStr = "https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&current_weather=true"
      let url = URL(string: urlStr)!
      let request = URLRequest(url: url)
      let task = URLSession.shared.dataTask(with: request){ data,response,error in
          if let data, let weather = try? JSONDecoder().decode(WeatherData.self, from: data){
              DispatchQueue.main.async {
                  self.weatherLabel.text = "\(weather.currentWeather.temperature)"
              }
              //print(weather.currentWeather.temperature)
          } else {
              print("Failed")
          }
      }
      task.resume()
      }
}
    

    




