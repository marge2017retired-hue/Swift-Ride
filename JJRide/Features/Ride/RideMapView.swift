import SwiftUI
import MapKit

struct RideMapView: View {
    @State private var cameraPosition: MapCameraPosition = .userLocation(fallback: .automatic)
    @State private var showingRequestConfirmation = false

    var body: some View {
        ZStack(alignment: .top) {
            Map(position: $cameraPosition) {
                UserAnnotation()
            }
            .mapControls {
                MapCompass()
                MapScaleView()
                MapUserLocationButton()
            }
            .ignoresSafeArea()

            VStack(spacing: 0) {
                header
                Spacer()
                rideRequestCard
            }
            .padding(.horizontal, 18)
            .padding(.top, 8)
            .padding(.bottom, 12)
        }
        .alert("Ride request", isPresented: $showingRequestConfirmation) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Ride matching will be available when the driver service is connected.")
        }
    }

    private var header: some View {
        HStack(spacing: 12) {
            Image(systemName: "line.3.horizontal")
                .font(.system(size: 18, weight: .semibold))
                .frame(width: 44, height: 44)
                .background(.white, in: Circle())
                .accessibilityLabel("Menu")

            Text("JJ RODE")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .tracking(1.5)

            Spacer()

            Image(systemName: "person.crop.circle")
                .font(.system(size: 22))
                .frame(width: 44, height: 44)
                .background(.white, in: Circle())
                .accessibilityLabel("Account")
        }
        .padding(10)
        .background(.white.opacity(0.94), in: Capsule())
        .shadow(color: .black.opacity(0.12), radius: 12, y: 4)
    }

    private var rideRequestCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Where to?")
                        .font(.title2.bold())
                    Text("Choose a destination to get started")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 12) {
                Image(systemName: "location.fill")
                    .foregroundStyle(.blue)
                VStack(alignment: .leading, spacing: 3) {
                    Text("Pickup")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text("Your current location")
                        .font(.subheadline.weight(.medium))
                }
                Spacer()
                Text("EDIT")
                    .font(.caption.bold())
                    .foregroundStyle(.blue)
            }
            .padding(13)
            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14))

            HStack {
                Label("Estimated fare", systemImage: "dollarsign.circle")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Shown after destination")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
            }

            Button {
                showingRequestConfirmation = true
            } label: {
                Text("Find a ride")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .foregroundStyle(.white)
                    .background(Color.blue, in: RoundedRectangle(cornerRadius: 14))
            }
            .accessibilityHint("Starts matching once the ride service is connected")
        }
        .padding(20)
        .background(.white, in: RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.16), radius: 18, y: 6)
    }
}

#Preview {
    RideMapView()
}
