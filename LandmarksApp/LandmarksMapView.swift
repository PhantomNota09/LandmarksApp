//
//  LandmarksMapView.swift
//  LandmarksApp
//
//  Created by Surya Rayala on 3/18/26.
//

import SwiftUI
import MapKit  //this is the framework that provides Map functionality, location coordinates, and markers

struct LandmarksMapView: View {
    
    @State private var mapCenter: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194)
    
    // Map​Camera​Position is the type - it tells the map where to look
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // The exact point the map centers on
            span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2) // zoom level
        )
    )
    
    @State private var pinnedLocations: [CLLocationCoordinate2D] = []
    
    var body: some View {
            VStack(spacing: 0){
                Map(position: $cameraPosition) {
                    ForEach(pinnedLocations.indices, id: \.self) { index in
                        Marker("Pin \(index + 1)", coordinate: pinnedLocations[index])
                    }
                }
                .onMapCameraChange { context in
                    mapCenter = context.region.center
                }
                
                Button(action: {
                    pinCurrentLocation()
                }) {
                    Text("Pin Center Location")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .bold()
                }
                
                List {
                    ForEach(pinnedLocations.indices, id: \.self) { index in
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Pin \(index + 1)")
                                .font(.headline)
                            Text("Latitude: \(pinnedLocations[index].latitude)")
                                .font(.subheadline)
                            Text("Longitude: \(pinnedLocations[index].longitude)")
                                .font(.subheadline)
                        }
                        .padding(.vertical, 4)
                        .onTapGesture {
                            moveCamera(to: pinnedLocations[index])
                        }
                    }
                }
        }
    }

    // Function to save the current center of the map
    func pinCurrentLocation() {
        pinnedLocations.append(mapCenter)
        print("Pinned location: \(mapCenter.latitude), \(mapCenter.longitude)")
    }
    
    func moveCamera(to coordinate: CLLocationCoordinate2D) {
        cameraPosition = .region(
            MKCoordinateRegion(
                center: coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            )
        )
    }
}

#Preview {
    LandmarksMapView()
}
