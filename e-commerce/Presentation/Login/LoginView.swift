//
//  LoginView.swift
//  e-commerce
//
//  Created by Sofwan Nuha Al Faruq on 24/08/26.
//

import SwiftUI

public struct LoginView: View {
    @State private var viewModel: LoginViewModel
    @Environment(\.colorScheme) private var colorScheme

    public init(viewModel: LoginViewModel? = nil) {
        self._viewModel = State(initialValue: viewModel ?? LoginViewModel())
    }

    public var body: some View {
        NavigationStack {
            ZStack {
                Color(uiColor: .systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 28) {
                        Spacer(minLength: 40)

                        // Apple Header Icon & Title
                        VStack(spacing: 12) {
                            ZStack {
                                Circle()
                                    .fill(AppleTheme.appleBlue.opacity(0.12))
                                    .frame(width: 80, height: 80)

                                Image(systemName: "applelogo")
                                    .font(.title)
                                    .foregroundColor(.primary)
                            }

                            Text("Sign in with Apple ID")
                                .font(.title2.weight(.bold))
                                .foregroundColor(.primary)

                            Text("Enter your credentials to access the Apple Store")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 20)
                        }

                        // Form Inputs Card
                        VStack(spacing: 14) {
                            // Email Field
                            HStack(spacing: 12) {
                                Image(systemName: "envelope.fill")
                                    .foregroundColor(AppleTheme.appleBlue)
                                    .frame(width: 24)

                                TextField("Apple ID (Email)", text: $viewModel.email)
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                    .disableAutocorrection(true)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .fill(Color(uiColor: .secondarySystemGroupedBackground))
                            )

                            // Password Field
                            HStack(spacing: 12) {
                                Image(systemName: "lock.fill")
                                    .foregroundColor(AppleTheme.appleBlue)
                                    .frame(width: 24)

                                if viewModel.isPasswordSecured {
                                    SecureField("Password", text: $viewModel.password)
                                } else {
                                    TextField("Password", text: $viewModel.password)
                                        .autocapitalization(.none)
                                        .disableAutocorrection(true)
                                }

                                Button(action: { viewModel.isPasswordSecured.toggle() }) {
                                    Image(systemName: viewModel.isPasswordSecured ? "eye.slash.fill" : "eye.fill")
                                        .foregroundColor(.secondary)
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .fill(Color(uiColor: .secondarySystemGroupedBackground))
                            )

                            // Quick Fill Demo Account
                            HStack {
                                Spacer()
                                Button(action: {
                                    AppleTheme.haptic(.light)
                                    viewModel.fillDemoCredentials()
                                }) {
                                    HStack(spacing: 4) {
                                        Image(systemName: "sparkles")
                                            .font(.caption2)
                                        Text("Fill Demo Account")
                                            .font(.caption.weight(.semibold))
                                    }
                                    .foregroundColor(AppleTheme.appleBlue)
                                }
                            }
                            .padding(.horizontal, 4)
                        }
                        .padding(.horizontal, 16)

                        // Error Banner if Login Fails
                        if case .failure(let errorMsg) = viewModel.loginState {
                            HStack {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.red)
                                Text(errorMsg)
                                    .font(.caption)
                                    .foregroundColor(.red)
                                Spacer()
                            }
                            .padding(12)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(12)
                            .padding(.horizontal, 16)
                        }

                        // Action Buttons
                        VStack(spacing: 12) {
                            // Primary Sign In Button
                            Button(action: {
                                AppleTheme.haptic(.medium)
                                Task {
                                    await viewModel.login()
                                }
                            }) {
                                HStack(spacing: 8) {
                                    if viewModel.loginState.isLoading {
                                        ProgressView().tint(.white)
                                    } else {
                                        Text("Sign In")
                                            .font(.headline.weight(.bold))
                                        Image(systemName: "arrow.right")
                                            .font(.subheadline.weight(.bold))
                                    }
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    Capsule()
                                        .fill(viewModel.isFormValid ? AppleTheme.appleBlue : Color.gray.opacity(0.4))
                                )
                            }
                            .disabled(!viewModel.isFormValid || viewModel.loginState.isLoading)

                            // Sign in with Apple Demo Quick Action
                            Button(action: {
                                AppleTheme.haptic(.medium)
                                viewModel.fillDemoCredentials()
                                Task {
                                    await viewModel.login()
                                }
                            }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "applelogo")
                                    Text("Continue with Demo Account")
                                        .font(.subheadline.weight(.semibold))
                                }
                                .foregroundColor(.primary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(
                                    Capsule()
                                        .fill(Color(uiColor: .secondarySystemGroupedBackground))
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(Color(uiColor: .separator).opacity(0.3), lineWidth: 0.5)
                                )
                            }
                        }
                        .padding(.horizontal, 16)

                        Spacer(minLength: 20)
                    }
                    .padding(.vertical)
                }
            }
        }
    }
}

