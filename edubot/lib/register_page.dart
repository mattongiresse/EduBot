import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  String nom = '';
  String prenom = '';
  DateTime? dateNaissance;
  String statut = 'Étudiant';
  String email = '';
  String password = '';
  String confirmPassword = '';
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Créer un compte'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => setState(() => nom = val),
                validator: (val) => val!.isEmpty ? 'Entrez votre nom' : null,
              ),
              const SizedBox(height: 15),
              
              // Champ Prénom
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Prénom',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => setState(() => prenom = val),
                validator: (val) => val!.isEmpty ? 'Entrez votre prénom' : null,
              ),
              const SizedBox(height: 15),
              
              // Champ Date de naissance
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Date de naissance',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now().subtract(const Duration(days: 6570)), // 18 ans
                    firstDate: DateTime(1950),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setState(() => dateNaissance = date);
                  }
                },
                controller: TextEditingController(
                  text: dateNaissance != null 
                    ? '${dateNaissance!.day}/${dateNaissance!.month}/${dateNaissance!.year}'
                    : '',
                ),
                validator: (val) => dateNaissance == null ? 'Sélectionnez votre date de naissance' : null,
              ),
              const SizedBox(height: 15),
              
              // Champ Statut
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Statut',
                  border: OutlineInputBorder(),
                ),
                value: statut,
                items: const [
                  DropdownMenuItem(value: 'Étudiant', child: Text('Étudiant')),
                  DropdownMenuItem(value: 'Formateur', child: Text('Formateur')),
                ],
                onChanged: (val) => setState(() => statut = val!),
                validator: (val) => val == null ? 'Sélectionnez votre statut' : null,
              ),
              const SizedBox(height: 15),
              
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: (val) => setState(() => email = val),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Entrez un email';
                  }
                  // Vérification du format email
                  final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                  if (!emailRegex.hasMatch(val)) {
                    return 'Format email invalide (ex: nom@domaine.com)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                obscureText: _obscurePassword,
                onChanged: (val) => setState(() => password = val),
                validator: (val) =>
                    val!.length < 6 ? 'Minimum 6 caractères' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Confirmer mot de passe',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureConfirmPassword ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                  ),
                ),
                obscureText: _obscureConfirmPassword,
                onChanged: (val) => setState(() => confirmPassword = val),
                validator: (val) =>
                    val != password ? 'Les mots de passe ne correspondent pas' : null,
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Ici tu peux enregistrer dans Firebase ou autre
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Inscription réussie')),
                    );
                    Navigator.pop(context); // Retour à la page de connexion
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('S’inscrire', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Retour à la page login
                },
                child: const Text('Déjà un compte ? Se connecter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
