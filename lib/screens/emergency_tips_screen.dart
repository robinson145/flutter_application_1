import 'package:flutter/material.dart';

class EmergencyTipsScreen extends StatelessWidget {
  const EmergencyTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Guide & First Aid"),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red[700]!, Colors.orange[600]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.emergency,
                    size: 60,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "BE PREPARED.\nSAVE LIVES.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Comprehensive emergency response guide for Oas residents. Learn critical first aid, disaster preparedness, and life-saving techniques before professionals arrive.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.9),
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // EMERGENCY HOTLINES CARD
            _buildSectionCard(
              title: "EMERGENCY HOTLINES",
              icon: Icons.phone_in_talk,
              color: Colors.red,
              child: Column(
                children: [
                  _buildHotlineRow("National Emergency", "911", Colors.red),
                  _buildHotlineRow("MDRRMO Oas", "0908-123-4567", Colors.green),
                  _buildHotlineRow("PNP Oas", "0909-234-5678", Colors.blue),
                  _buildHotlineRow("BFP Oas", "0910-345-6789", Colors.orange),
                  _buildHotlineRow("Oas Municipal Hall", "052-123-4567", Colors.purple),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.warning_amber, color: Colors.amber),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Save these numbers to your phone NOW. In an emergency, every second counts.",
                            style: TextStyle(fontSize: 12, color: Colors.brown),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // BEFORE PROFESSIONALS ARRIVE
            _buildSectionCard(
              title: "THE GOLDEN HOUR",
              icon: Icons.timer,
              color: Colors.orange,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTipItem(
                    icon: Icons.access_time_filled,
                    title: "First 5 Minutes",
                    description: "Call emergency services immediately. Stay calm. Assess the scene for YOUR safety before helping others. Do NOT become another victim.",
                    color: Colors.red,
                  ),
                  _buildTipItem(
                    icon: Icons.healing,
                    title: "Minutes 5-15",
                    description: "Perform critical first aid: stop severe bleeding, clear airways, begin CPR if needed. These actions determine survival rates.",
                    color: Colors.orange,
                  ),
                  _buildTipItem(
                    icon: Icons.local_hospital,
                    title: "Minutes 15-60",
                    description: "Continue first aid. Keep victim stable. Gather information for responders: what happened, victim's condition, any medications.",
                    color: Colors.green,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Text(
                          "KEY PRINCIPLE",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.blue,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Your role as a citizen responder is to BRIDGE THE GAP between the incident and professional arrival. You are NOT replacing paramedics, police, or firefighters — you are keeping someone alive until they get there.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.6,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // SEVERE BLEEDING
            _buildSectionCard(
              title: "SEVERE BLEEDING CONTROL",
              icon: Icons.bloodtype,
              color: Colors.red,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStepNumber(
                    number: "1",
                    title: "RECOGNIZE",
                    description: "Spurting blood = arterial (life-threatening). Steady flow = venous. Oozing = capillary. ANY excessive bleeding requires immediate action.",
                  ),
                  _buildStepNumber(
                    number: "2",
                    title: "APPLY DIRECT PRESSURE",
                    description: "Use clean cloth, gauze, or clothing. Press HARD directly on the wound. Do NOT remove soaked material — add more layers on top. Removing it dislodges clots.",
                  ),
                  _buildStepNumber(
                    number: "3",
                    title: "ELEVATE",
                    description: "Raise the wounded limb above heart level if possible. This reduces blood flow to the area. Do NOT elevate if you suspect a fracture.",
                  ),
                  _buildStepNumber(
                    number: "4",
                    title: "PRESSURE POINTS (Last Resort)",
                    description: "If direct pressure fails after 10 minutes, press the artery between wound and heart: Brachial (arm) or Femoral (leg). Use flat palm, not fingers.",
                  ),
                  _buildStepNumber(
                    number: "5",
                    title: "TOURNIQUET",
                    description: "Only for life-threatening limb bleeding when all else fails. Apply 2-3 inches above wound (not on joint). Tighten until bleeding stops. Note TIME applied. Tell responders.",
                  ),
                  const SizedBox(height: 16),
                  _buildWarningBox(
                    title: "DO NOT",
                    items: [
                      "Do NOT use a tourniquet on head, neck, or torso",
                      "Do NOT remove embedded objects (stabilize them)",
                      "Do NOT apply ointment or powder to severe wounds",
                      "Do NOT give food or drink to bleeding victims",
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // CPR & CHOKING
            _buildSectionCard(
              title: "CPR & CHOKING",
              icon: Icons.favorite,
              color: Colors.pink,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.pink[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.pink),
                    ),
                    child: const Column(
                      children: [
                        Text(
                          "CPR SEQUENCE: C-A-B",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.pink,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Compressions → Airway → Breathing\n\n"
                          "1. Check responsiveness (shake & shout)\n"
                          "2. Call for help / Send someone to call 911\n"
                          "3. Check pulse (carotid artery, 10 seconds max)\n"
                          "4. Begin compressions: 100-120 per minute, 2 inches deep\n"
                          "5. 30 compressions : 2 rescue breaths (if trained)\n"
                          "6. Continue until AED arrives or victim breathes",
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.8,
                            color: Colors.pink,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildStepNumber(
                    number: "A",
                    title: "ADULT CHOKING (Heimlich)",
                    description: "Stand behind victim. Make fist above navel, thumb side in. Grasp fist with other hand. Quick, upward thrusts. Repeat until object dislodges or victim becomes unconscious.",
                  ),
                  _buildStepNumber(
                    number: "B",
                    title: "INFANT CHOKING (Under 1 Year)",
                    description: "5 back blows between shoulder blades (support head). Turn over. 5 chest thrusts (2 fingers, center of chest). Repeat. NEVER do abdominal thrusts on infants.",
                  ),
                  _buildStepNumber(
                    number: "C",
                    title: "UNCONSCIOUS CHOKING",
                    description: "Lower to ground. Begin CPR. Each time you open airway for breaths, look for object. If visible, remove with finger sweep. Do NOT blind finger sweep.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // BURNS
            _buildSectionCard(
              title: "BURNS & SCALDS",
              icon: Icons.local_fire_department,
              color: Colors.deepOrange,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBurnTypeCard(
                    degree: "1ST DEGREE",
                    appearance: "Red, painful, no blisters",
                    action: "Cool with running water 10-20 min. Aloe vera or moisturizer. No ice.",
                    color: Colors.orange,
                  ),
                  _buildBurnTypeCard(
                    degree: "2ND DEGREE",
                    appearance: "Blisters, severe pain, swelling",
                    action: "Cool water 10-20 min. DO NOT pop blisters. Loose sterile dressing. Elevate if possible.",
                    color: Colors.deepOrange,
                  ),
                  _buildBurnTypeCard(
                    degree: "3RD DEGREE",
                    appearance: "White/charred, leathery, numb (nerve damage)",
                    action: "EMERGENCY. Call 911. DO NOT cool extensively. Cover with clean dry cloth. Elevate. Monitor for shock.",
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  _buildWarningBox(
                    title: "BURN MYTHS — NEVER DO",
                    items: [
                      "NEVER apply ice directly (causes tissue damage)",
                      "NEVER use butter, oil, or toothpaste",
                      "NEVER pop blisters (infection risk)",
                      "NEVER remove clothing stuck to burn",
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // FRACTURES & SPRAINS
            _buildSectionCard(
              title: "FRACTURES, SPRAINS & DISLOCATIONS",
              icon: Icons.personal_injury,
              color: Colors.blueGrey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStepNumber(
                    number: "1",
                    title: "DO NOT MOVE",
                    description: "Unless immediate danger (fire, traffic). Moving a spinal injury victim can cause permanent paralysis. Stabilize head and neck.",
                  ),
                  _buildStepNumber(
                    number: "2",
                    title: "RICE METHOD (Sprains)",
                    description: "Rest — stop activity\nIce — 20 min on, 20 min off (48 hours)\nCompression — elastic bandage, not too tight\nElevation — above heart level",
                  ),
                  _buildStepNumber(
                    number: "3",
                    title: "FRACTURE SIGNS",
                    description: "Deformity, grinding sensation, inability to bear weight, bruising, swelling. Do NOT attempt to straighten. Splint in position found using rigid material + padding.",
                  ),
                  _buildStepNumber(
                    number: "4",
                    title: "OPEN FRACTURES",
                    description: "Bone protruding through skin. Cover with sterile dressing. Do NOT push bone back in. Immobilize joint above AND below fracture. Check circulation beyond injury.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // NATURAL DISASTERS — OAS SPECIFIC
            _buildSectionCard(
              title: "NATURAL DISASTERS (OAS, ALBAY)",
              icon: Icons.tsunami,
              color: Colors.teal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDisasterCard(
                    title: "TYPHOON / FLOODING",
                    icon: Icons.water,
                    color: Colors.blue,
                    beforeList: [
                      "Monitor PAGASA alerts via radio/app",
                      "Prepare Go-Bag: 3-day water, canned food, flashlight, radio, meds, documents in waterproof bag",
                      "Know evacuation route to designated center",
                      "Secure roof, clear drains, trim trees",
                    ],
                    duringList: [
                      "Evacuate EARLY — don't wait for mandatory order",
                      "Avoid crossing flooded roads (6 inches sweeps cars)",
                      "Stay indoors, away from windows",
                      "Turn off main electrical breaker if flooding",
                    ],
                    afterList: [
                      "Do NOT enter flooded buildings — structural collapse risk",
                      "Boil ALL water before drinking",
                      "Document damage with photos for insurance/MDRRMO",
                      "Watch for electrocution from downed lines in water",
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildDisasterCard(
                    title: "MAYON VOLCANO ASHFALL",
                    icon: Icons.volcano,
                    color: Colors.brown,
                    beforeList: [
                      "Stock N95 masks (cloth masks useless against ash)",
                      "Cover water tanks, seal windows/doors",
                      "Protect electronics, have battery backups",
                    ],
                    duringList: [
                      "Stay indoors, close all windows/doors",
                      "Wear long sleeves, goggles, N95 mask if outside",
                      "Wet ash before cleaning (dry ash is abrasive)",
                      "Keep gutters clear — ash is heavy, causes collapse",
                    ],
                    afterList: [
                      "Clean roofs carefully — wet ash weighs 10x dry",
                      "Wash vegetables thoroughly — ash is toxic",
                      "Check vehicle air filters — replace immediately",
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildDisasterCard(
                    title: "EARTHQUAKE",
                    icon: Icons.vibration,
                    color: Colors.purple,
                    beforeList: [
                      "Secure heavy furniture to walls",
                      "Identify safe spots: sturdy table, interior wall",
                      "Keep shoes near bed (broken glass hazard)",
                    ],
                    duringList: [
                      "DROP, COVER, HOLD ON",
                      "Indoors: Under sturdy table, away from windows/glass",
                      "Outdoors: Open area, away from buildings/power lines",
                      "In vehicle: Pull over, stay inside until shaking stops",
                    ],
                    afterList: [
                      "Check for injuries, gas leaks, electrical damage",
                      "Expect aftershocks — be ready to drop again",
                      "Use radio for emergency broadcasts",
                      "Do NOT use elevators",
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // POISON & CHEMICAL
            _buildSectionCard(
              title: "POISONING & CHEMICAL EXPOSURE",
              icon: Icons.science,
              color: Colors.purple,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStepNumber(
                    number: "1",
                    title: "IDENTIFY",
                    description: "What was swallowed/inhaled/touched? How much? When? Save container/label for poison control.",
                  ),
                  _buildStepNumber(
                    number: "2",
                    title: "CALL POISON CONTROL",
                    description: "Philippines: (02) 8524-1078 or 911. Do NOT induce vomiting unless instructed. Vomiting can cause further damage with corrosives or hydrocarbons.",
                  ),
                  _buildStepNumber(
                    number: "3",
                    title: "SKIN EXPOSURE",
                    description: "Remove contaminated clothing. Rinse skin with running water for 15-20 minutes. Do NOT use creams or ointments unless directed.",
                  ),
                  _buildStepNumber(
                    number: "4",
                    title: "INHALATION",
                    description: "Move victim to fresh air immediately. Loosen tight clothing. If not breathing, begin rescue breathing (avoid mouth-to-mouth if chemical exposure suspected — use barrier device).",
                  ),
                  _buildStepNumber(
                    number: "5",
                    title: "EYE EXPOSURE",
                    description: "Hold eyelid open. Flush with clean water for 15-20 minutes. Roll eyeball to ensure complete irrigation. Seek emergency care even if symptoms improve.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // SHOCK & UNCONSCIOUSNESS
            _buildSectionCard(
              title: "SHOCK & UNCONSCIOUSNESS",
              icon: Icons.bed,
              color: Colors.indigo,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStepNumber(
                    number: "1",
                    title: "RECOGNIZE SHOCK",
                    description: "Pale, cold, clammy skin. Rapid weak pulse. Shallow breathing. Confusion or anxiety. Nausea. These signs mean organs aren't getting enough blood.",
                  ),
                  _buildStepNumber(
                    number: "2",
                    title: "RECOVERY POSITION",
                    description: "For unconscious but breathing victims: Lay on side. Top leg bent for stability. Head tilted back, chin up. Arm under head. Prevents choking on vomit/tongue.",
                  ),
                  _buildStepNumber(
                    number: "3",
                    title: "TREATMENT",
                    description: "Lay flat on back, elevate legs 12 inches (unless head/spinal injury). Loosen tight clothing. Keep warm with blanket. Do NOT give food or drink. Reassure constantly.",
                  ),
                  _buildStepNumber(
                    number: "4",
                    title: "FAINTING",
                    description: "Lay flat, elevate legs. Loosen tight clothing. Fresh air. Splash cool water on face. Check breathing. If not recovered in 1 minute, call emergency.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // DISASTER PREPAREDNESS KIT
            _buildSectionCard(
              title: "GO-BAG CHECKLIST",
              icon: Icons.backpack,
              color: Colors.green,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildChecklistCategory(
                    title: "WATER & FOOD (3 days)",
                    checklistItems: ["4 liters water per person per day", "Canned food, energy bars, dried fruit", "Manual can opener", "Water purification tablets"],
                    checklistColor: Colors.blue,
                  ),
                  _buildChecklistCategory(
                    title: "TOOLS & SUPPLIES",
                    checklistItems: ["Flashlight + extra batteries", "Battery-powered radio", "Multi-tool or Swiss Army knife", "Duct tape, plastic sheeting", "Rope (20 meters)", "Whistle (3 blasts = distress signal)"],
                    checklistColor: Colors.orange,
                  ),
                  _buildChecklistCategory(
                    title: "HEALTH & HYGIENE",
                    checklistItems: ["First aid kit (comprehensive)", "Prescription medications (7-day supply)", "N95 masks, gloves, sanitizer", "Feminine supplies, diapers if needed", "Toilet paper, garbage bags"],
                    checklistColor: Colors.red,
                  ),
                  _buildChecklistCategory(
                    title: "DOCUMENTS & MONEY",
                    checklistItems: ["IDs, passports in waterproof bag", "Cash (ATMs may not work)", "Insurance papers", "Emergency contact list", "Photos of home/valuables for insurance"],
                    checklistColor: Colors.purple,
                  ),
                  _buildChecklistCategory(
                    title: "SPECIAL NEEDS",
                    checklistItems: ["Baby formula, diapers, pacifiers", "Pet food, leash, carrier", "Eyeglasses, hearing aid batteries", "Walking aids, wheelchair repair kit", "Important: Comfort items for children"],
                    checklistColor: Colors.teal,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // WHEN TO CALL vs WHEN TO REPORT
            _buildSectionCard(
              title: "APP vs 911 — WHEN TO USE WHAT",
              icon: Icons.phone_android,
              color: Colors.blue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "CALL 911 IMMEDIATELY",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text("• Life-threatening emergency in progress\n• Active violence or threat to life\n• Severe injuries requiring ambulance\n• Fire actively spreading\n• Person not breathing or unconscious", style: TextStyle(height: 1.8)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "USE THIS APP TO REPORT",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text("• Non-life-threatening incidents\n• Suspicious activity (no immediate danger)\n• Aftermath documentation (photos, location)\n• Flood/landslide monitoring (non-urgent)\n• Animal rescue, debris blocking roads\n• Follow-up on previous reports", style: TextStyle(height: 1.8)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.lightbulb, color: Colors.amber),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "When in doubt, CALL 911 first. You can still use the app to document and report after ensuring help is on the way.",
                            style: TextStyle(fontSize: 13, height: 1.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // FOOTER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Icon(Icons.health_and_safety, size: 40, color: Colors.red),
                  const SizedBox(height: 12),
                  const Text(
                    "Stay Safe, Oas!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "This guide is maintained by MDRRMO Oas. For training requests or corrections, contact the Municipal Disaster Office.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Version 1.0 | Updated May 2026",
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // HELPER WIDGETS

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildHotlineRow(String name, String number, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.phone, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
          ),
          Text(
            number,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipItem({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepNumber({
    required String number,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningBox({required String title, required List<String> items}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("• ", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red[800],
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildBurnTypeCard({
    required String degree,
    required String appearance,
    required String action,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  degree,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "Appearance: $appearance",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            action,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[800],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisasterCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<String> beforeList,
    required List<String> duringList,
    required List<String> afterList,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildPhaseSection("BEFORE", beforeList, Colors.green),
          const SizedBox(height: 12),
          _buildPhaseSection("DURING", duringList, Colors.orange),
          const SizedBox(height: 12),
          _buildPhaseSection("AFTER", afterList, Colors.blue),
        ],
      ),
    );
  }

  Widget _buildPhaseSection(String phase, List<String> items, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            phase,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 6, left: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("→ ", style: TextStyle(color: color, fontWeight: FontWeight.bold)),
              Expanded(
                child: Text(
                  item,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildChecklistCategory({
    required String title,
    required List<String> checklistItems,
    required Color checklistColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: checklistColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: checklistColor.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: checklistColor, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: checklistColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...checklistItems.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 26),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("☐ ", style: TextStyle(color: checklistColor)),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}