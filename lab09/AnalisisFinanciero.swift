import SwiftUI

struct AnalisisFinanciero: View {

    @State private var activoCorriente = ""
    @State private var pasivoCorriente = ""
    @State private var activoTotal = ""
    @State private var pasivoTotal = ""
    @State private var ventasNetas = ""
    @State private var utilidadNeta = ""

    @State private var liquidez = 0.0
    @State private var capitalTrabajo = 0.0
    @State private var endeudamiento = 0.0
    @State private var margenNeto = 0.0
    @State private var roa = 0.0

    @State private var resultado = ""

    var body: some View {

        NavigationView {
            
            VStack(spacing: 15) {

                Text("Analisis Financiero")
                    .font(.largeTitle)

                TextField("Activo Corriente", text: $activoCorriente)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                TextField("Pasivo Corriente", text: $pasivoCorriente)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                TextField("Activo Total", text: $activoTotal)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                TextField("Pasivo Total", text: $pasivoTotal)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                TextField("Ventas Netas", text: $ventasNetas)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                TextField("Utilidad Neta", text: $utilidadNeta)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                Button(action: calcularIndicadores) {

                    Text("Calcular")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }

                Text("Liquidez Corriente: \(liquidez, specifier: "%.2f")")

                Text("Capital Trabajo: \(capitalTrabajo, specifier: "%.2f")")

                Text("Endeudamiento: \(endeudamiento, specifier: "%.2f") %")

                Text("Margen Neto: \(margenNeto, specifier: "%.2f") %")

                Text("ROA: \(roa, specifier: "%.2f") %")

                Text(resultado)
                    .padding()

                Spacer()
                
            }
        }
    }

    func calcularIndicadores() {

        let ac = Double(activoCorriente) ?? 0
        let pc = Double(pasivoCorriente) ?? 0
        let at = Double(activoTotal) ?? 0
        let pt = Double(pasivoTotal) ?? 0
        let vn = Double(ventasNetas) ?? 0
        let un = Double(utilidadNeta) ?? 0

        liquidez = ac / pc
        capitalTrabajo = ac - pc
        endeudamiento = (pt / at) * 100
        margenNeto = (un / vn) * 100
        roa = (un / at) * 100

        resultado = ""

        if liquidez > 1 {
            resultado += "La empresa tiene capacidad para pagar sus obligaciones.\n"
        }

        if endeudamiento > 70 {
            resultado += "La empresa presenta un alto nivel de endeudamiento.\n"
        }

        if margenNeto < 10 {
            resultado += "La rentabilidad de la empresa es reducida."
        }
    }
}

