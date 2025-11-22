
import SwiftUI
import UIKit
import Combine

struct CameraPlusView: View {
    @StateObject private var imageProcessor = ImageProcessor()
    @State private var showingImagePicker = false
    @State private var showingFilterOptions = false
    @State private var sourceType: UIImagePickerController.SourceType = .camera
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                if let processedImage = imageProcessor.processedImage {
                    Image(uiImage: processedImage)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 300)
                        .cornerRadius(12)
                    
                    HStack(spacing: 20) {
                        Button("Save Photo") {
                            PhotoSaver.saveImage(processedImage) { success in
                                if success {
                                    print("Photo saved successfully!")
                                } else {
                                    print("Failed to save photo")
                                }
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        
                        Button("Apply Filter") {
                            showingFilterOptions = true
                        }
                        .buttonStyle(.bordered)
                    }
                } else {
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                        .foregroundColor(.gray)
                        .padding()
                    
                    Text("No photo selected")
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                HStack(spacing: 30) {
                    Button(action: {
                        sourceType = .camera
                        showingImagePicker = true
                    }) {
                        VStack {
                            Image(systemName: "camera")
                                .font(.largeTitle)
                            Text("Camera")
                                .font(.caption)
                        }
                    }
                    
                    Button(action: {
                        sourceType = .photoLibrary
                        showingImagePicker = true
                    }) {
                        VStack {
                            Image(systemName: "photo.on.rectangle")
                                .font(.largeTitle)
                            Text("Library")
                                .font(.caption)
                        }
                    }
                }
                .buttonStyle(.bordered)
            }
            .padding()
            .navigationTitle("CameraPlus")
            .sheet(isPresented: $showingImagePicker) {
                ImagePicker(sourceType: sourceType, imageProcessor: imageProcessor)
            }
            .sheet(isPresented: $showingFilterOptions) {
                FilterOption(imageProcessor: imageProcessor)
            }
        }
    }
}
