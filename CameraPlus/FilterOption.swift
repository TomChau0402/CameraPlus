
import SwiftUI

struct FilterOption: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var imageProcessor: ImageProcessor
    
    let filters = [
        ("None", "No Filter"),
        ("Sepia", "Sepia Tone"),
        ("Mono", "Monochrome"),
        ("Vibrant", "Vibrance"),
        ("Blur", "Gaussian Blur")
    ]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(filters, id: \.0) { filter in
                    Button(action: {
                        imageProcessor.applyFilter(filter.0)
                        dismiss()
                    }) {
                        HStack {
                            Text(filter.1)
                            Spacer()
                            if imageProcessor.currentFilter == filter.0 {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Select Filter")
            .navigationBarItems(trailing: Button("Done") {
                dismiss()
            })
        }
    }
}
