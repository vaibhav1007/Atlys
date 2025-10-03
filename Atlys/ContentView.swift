//
//  ContentView.swift
//  Atlys
//
//  Created by Vaibhav Gupta on 02/10/25.
//

import SwiftUI

struct ContentView: View {
    @State private var phoneNumber = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack{
                    HStack(spacing: 4) {
                        Text("atlys")
                            .font(.system(size: 38, weight: .bold))
                            .foregroundColor(.primary)
                        
                        Image(systemName: "airplane")
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundColor(.blue)
                            .rotationEffect(.degrees(-45))
                            .offset(x: -4, y: -8)
                    }
                    
                    Text("visas on time")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.blue)
                        .tracking(0.5)
                }
                .padding(.top, 16)
                
                CarouselView(
                    images: [
                        "Thailand",
                        "Paris",
                        "NewYork",
                        "Malysia",
                        "Dubai"
                    ]
                )
                .padding(.top, 8)
                
                VStack(spacing: 8) {
                    Text("Get Visas\nOn Time")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(2)
                        .padding(.top, 62)
                    
                    HStack(spacing: 12) {
                        HStack(spacing: 6) {
                            Image(systemName: "flag.fill")
                                .font(.system(size: 18))
                                .foregroundColor(.orange)
                            
                            Text("+91")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.primary)
                            
                            Image(systemName: "chevron.down")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(.leading, 16)
                        
                        TextField("Enter mobile number", text: $phoneNumber)
                            .font(.system(size: 16))
                            .keyboardType(.phonePad)
                    }
                    .frame(height: 48)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.secondary))
                    .cornerRadius(14)
                    .padding(.horizontal, 24)
                    
                    Button(action: {}) {
                        Text("Continue")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 48)
                            .background(
                                LinearGradient(
                                    colors: [Color.blue.opacity(0.7), Color.purple.opacity(0.6)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                    }
                    .padding(.horizontal, 24)
                    
                    HStack(spacing: 16) {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 1)
                        
                        Text("or")
                            .font(.system(size: 18))
                        
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 1)
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 4)
                    
                    HStack(spacing: 28) {
                        SocialLoginButton(icon: "g.circle.fill", color: .red)
                        SocialLoginButton(icon: "apple.logo", color: .primary)
                        SocialLoginButton(icon: "envelope.fill", color: .primary)
                    }
                    .padding(.bottom, 12)
                    
                    HStack(spacing: 4) {
                        Text("By continuing, you agree to our")
                            .font(.system(size: 12))
                        
                        Text("terms")
                            .font(.system(size: 12, weight: .medium))
                            .underline()
                        
                        Text("&")
                            .font(.system(size: 12))
                        
                        Text("privacy policy")
                            .font(.system(size: 12, weight: .medium))
                            .underline()
                        
                        Text(".")
                            .font(.system(size: 12))
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 20)
                }
            }
        }
    }
}

// MARK: - Social Login Button
struct SocialLoginButton: View {
    let icon: String
    let color: Color
    
    var body: some View {
        Button(action: {}) {
            Image(systemName: icon)
                .font(.system(size: 26))
                .foregroundColor(color)
                .frame(width: 60, height: 60)
                .background(Color(.systemGray6))
                .cornerRadius(14)
        }
    }
}

#Preview {
    ContentView()
}
