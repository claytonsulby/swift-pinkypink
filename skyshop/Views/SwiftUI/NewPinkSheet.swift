//
//  +PinkSheet.swift
//  skyshop
//
//  Created by Clayton Sulby on 11/27/20.
//

import SwiftUI

struct NewPinkSheet: View {
    
    @EnvironmentObject var pinkModel:PinkModel
    
    @State var showingPicker:Bool = false
    @Binding var newPinkBool:Bool
    
    @State var textFieldBinding:String = ""
    @Binding var pickerColor:Color
    
    @State var imageColors:UIImageColors? = nil
    @State var inputImage:UIImage? = nil
    @State var image:Image? = nil
    
    var colors:[UIColor]? {
        
        var temp:[UIColor]
        
        if imageColors == nil {
            return nil
        } else {
            temp = [
                imageColors!.background,
                imageColors!.primary,
                imageColors!.secondary,
                imageColors!.detail
            ]
            
            temp.removeAll(where: { $0.hex == "000000" || $0.hex == "FFFFFF" } )
            
            return temp
        }
    }
    
    var hex:String { pickerColor.hex }

    
    var body: some View {
        GeometryReader{ geometry in
            VStack{
                
                Rectangle()
                    .frame(height: 250)
                    .foregroundColor(pinkModel.currentColor) //FIXME: fatal error sometimes missing pinkModel as environment object
                    .ignoresSafeArea(edges: [.top, .leading, .trailing])
                
                Group {
                    
                    
                    ColorPicker(selection: $pickerColor, label: {
                        TextField("Name your color.", text: $textFieldBinding)
                            .foregroundColor(pinkModel.currentColor)
                            .font(.system(size: 25, design: .rounded))
                    })
                    .onChange(of: pickerColor) { newValue in
                        pinkModel.currentColor = newValue
                    }
                    .font(.system(.caption, design: .rounded))
                    .foregroundColor(.primary)
                    
                    HStack {
                        Text("#\(pinkModel.currentColor.hex)")
                            .font(.system(.caption, design: .rounded))
                            .foregroundColor(.primary)
                        Spacer()
                    }
                    
                    HStack{
                        
                        Button(action: {
                            newPinkBool.toggle()
                            if image != nil {
                                let url = pinkModel.addToDocuments(name: textFieldBinding, image: inputImage!)
                                pinkModel.addPink(name: textFieldBinding, hex: pickerColor.hex, url: url)
                            } else {
                                pinkModel.addPink(name: textFieldBinding, hex: pickerColor.hex, url: nil)
                            }
                            
                            
                            pinkModel.savePinks()
                        }) {
                            Text("Add Pink")
                                .padding()
                        }
                        .background(RoundedRectangle(cornerRadius: 15).opacity(0.2))
                        
                        Button(action: {
                            if image == nil {
                                showingPicker.toggle()
                            } else {
                                image = nil
                            }
                        }) {
                            Text((image == nil ? "Choose from Photo" : "Clear photo"))
                                .padding()
                        }
                        .background(RoundedRectangle(cornerRadius: 15).opacity(0.2))
                        .sheet(isPresented: $showingPicker, onDismiss: loadImage) {
                            ImagePicker(image: self.$inputImage)
                        }
                        
                    }
                    
                    Spacer(minLength: geometry.size.height/20)
                    
                    if image != nil
                    {
                        HStack(alignment: .top) {
                            Spacer()
                            Button(action: { showingPicker.toggle() }) {
                                image!
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .if( inputImage!.size.height < inputImage!.size.width){
                                        $0.frame(maxWidth: geometry.size.width/1.1, maxHeight: ((geometry.size.width/1.1)*(inputImage!.size.height / inputImage!.size.width)), alignment: .bottom)
                                    } else: {
                                        $0.frame(maxWidth: ((inputImage!.size.width * geometry.size.height/2.5) / inputImage!.size.height), maxHeight: geometry.size.height/2.5, alignment: .bottom)
                                    }
                                    .clipShape(RoundedRectangle(cornerRadius: 25.0))
                            }
                            
                            VStack {
                                
                                ForEach(colors!, id:\.self){ color in
                                    
                                    Button(action: {
                                        pickerColor = Color(color)
                                        pinkModel.currentColor = Color.init(hex: color.hex)
                                    }) {
                                        RoundedRectangle(cornerRadius: 2.5)
                                            .frame(width: geometry.size.width/15, height: geometry.size.width/15, alignment: .center)
                                            .foregroundColor(Color(color))
                                    }
                                }
                            }
                            Spacer()
                        }
                        .sheet(isPresented: $showingPicker, onDismiss: loadImage) {
                            ImagePicker(image: self.$inputImage)
                        }
                    }
                    
                    Spacer(minLength: /*@START_MENU_TOKEN@*/0/*@END_MENU_TOKEN@*/)
                    
                }.padding([.leading, .trailing])
            }
        }
    }
    
    func loadImage() {
        guard let inputImage = inputImage else { return }
        image = Image(uiImage: inputImage)
        imageColors = inputImage.getColors()
        pickerColor = Color(imageColors!.background)
        pinkModel.currentColor = Color.init(hex: imageColors!.background.hex)
        
    }
    
}

//struct _PinkSheet_Previews: PreviewProvider {
//    static var previews: some View {
//        _PinkSheet()
//    }
//}
