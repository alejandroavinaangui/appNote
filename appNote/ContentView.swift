//
//  ContentView.swift
//  appNote
//
//  Created by Alejandro Avina on 1/13/26.
//

import SwiftUI
import Foundation // allows for user defaults

struct ContentView: View {
    
    func saveNotes(){
        UserDefaults.standard.set(notes,forKey:"notes")
    }
    
    func loadNotes(){
        if let savedNotes = UserDefaults.standard.stringArray(forKey:"notes"){
            notes = savedNotes
        }
    }
    
    @State var data:String = ""
    @State var onSubmital: Bool = false
    @State var notes : [String] = []
    @State var newData:String = ""
    @State var updateIndex:Int? = nil ;
    
    var body: some View {
        VStack {
            Text("Note App")
                .font(.system(size:60,weight:.bold))
            
            Spacer().frame(height:20)
            
            Text("Enter your notes")
                .frame(maxWidth:.infinity, alignment:.leading)
            
            TextEditor(text:$data)
                .padding()
                .border(Color.gray)
                .cornerRadius(10)
                .frame(minHeight:140, maxHeight:150)
            
            Button("Submit"){ notes.append(data); data = ""
                
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .font(.system(size:30,weight:.bold))
            
            ForEach(notes.indices,id:\.self){ index in
               
                
                if (updateIndex != index){
                    HStack{
                        Text(notes[index])
                        Button("Delete"){
                            notes.remove(at:index)
                        }
                        Button("Update"){
                            updateIndex = index
                            newData = notes[index]
                        }
                    }
                }
                else{
                    VStack{
                        TextEditor(text:$newData)
                            .padding()
                            .border(Color.gray)
                            .cornerRadius(10)
                            .frame(minHeight:140,maxHeight:130)
                        Button("Save"){
                            notes[index] = (newData);
                            updateIndex = nil
                            newData=""
                        }
                    }
                }
                
            }
            }
            .frame(maxWidth:.infinity,maxHeight:.infinity,alignment:.top)
            .padding()
            .onAppear{
                loadNotes()
            }
            .onChange(of:notes){
                saveNotes()
            }
        }
    }

    #Preview {
        ContentView()
    }

