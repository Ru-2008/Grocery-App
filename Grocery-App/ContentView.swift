//
//  ContentView.swift
//  GroceryList
//
//  Created by zeel hirapara on 17/12/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private
    var modelContext
    
    @Query private var items: [Item]
    var body: some View{
        
        NavigationStack{
            List{
                ForEach(items){
                    item in Text(item.title)
                        .foregroundStyle(item .isCompleted == false ? Color.primary: Color.accentColor)
                        .strikethrough(item .isCompleted)
                        .italic(item .isCompleted)
                        .swipeActions{
                            Button(role: .destructive){
                                withAnimation{
                                    modelContext
                                        .delete(item)
                                }
                            } label: {
                                Label("Delete", systemImage:"trash")
                            }
                        }
                                .swipeActions(edge: .leading){
                                    Button("done", systemImage:item.isCompleted == false ? "checkmark.circle": "x.circle"){
                                        item.isCompleted
                                            .toggle()
                                    }
                                
                            
                            .tint(item.isCompleted == false ? .green: .accentColor)
                        }
                        .listRowBackground(Color.white.opacity(0.3))
                }
                
            }
            .scrollContentBackground(.hidden)
            .background(
                LinearGradient(
                    colors: [.blue.opacity(0.5), .yellow.opacity(0.3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            .navigationTitle("🛒Grocery List")
            .toolbar {
                
                
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // TODO: Add new item
                    } label: {
                        Image(systemName: "carrot.fill")
                        
                        
                    }
                }
            }
            
        }
        
            .overlay{
                if items.isEmpty{
                    ContentUnavailableView("My list is not available yet.",systemImage:"cart.circle", description: Text("Add one to get started."))
                }
            }
        }
        
    }
   
#Preview ("Second List") {
    let sampleData: [Item]=[
        
    
        Item(title: "Amul dhoodh peta he india", isCompleted: false),
        Item(title: "asli masale sach sach M D H  MDH", isCompleted: false),
        Item(title: " are bhava bgvsbhfjvnslnjvi haa", isCompleted: false),
        Item(title: " are bhava bgvsbhfjvnslnjvi haa", isCompleted: .random())
        ]
        
        
    
    let container = try! ModelContainer(
        for: Item.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
        for item in sampleData{
            container.mainContext.insert(item)
        }
        return ContentView()
            .modelContainer(container)
    
}

#Preview("First List"){
    ContentView()
        .modelContainer(for: Item.self,inMemory: true)
}
