//
//  ListView.swift
//  TodoList
//
//  Created by Ömer Tarık Şener on 19.02.2026.
//

import SwiftUI

struct ListView: View {
    
    @EnvironmentObject var listViewModel: ListViewModel
    
    
    var body: some View {
        ZStack {
            if listViewModel.items.isEmpty {
                NoItemsView()
                    .transition(AnyTransition.opacity.animation(.easeIn))
            } else {
                List {
                    ForEach(listViewModel.items) { item in
                        ListRowView(item: item)
                            .onTapGesture {
                                withAnimation(.linear){
                                    listViewModel.updateItem(item: item)
                                }
                            }
                    }
                    .onDelete(perform : listViewModel.deleteItem )
                    .onMove(perform: listViewModel.moveItem )
                }
                .listStyle(.plain)
            }
        }
            .navigationTitle("Todo List 📋")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink("Add") {
                        AddView()
                    }
                }
            }
        
    }
    
    
}

#Preview {
    
    NavigationStack{
        ListView()
    }
    .environmentObject(ListViewModel())
}


