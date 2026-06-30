import Map "mo:core/Map";
import Nat "mo:core/Nat";
import Text "mo:core/Text";
import Time "mo:core/Time";
import Iter "mo:core/Iter";
import Runtime "mo:core/Runtime";
import Principal "mo:core/Principal";
import Array "mo:core/Array";
import Int "mo:core/Int";
import Char "mo:core/Char";
import Option "mo:core/Option";
import AccessControl "mo:caffeineai-authorization/access-control";

// Generated initial migration: seeds all stable actor state on a fresh
// install. Actor type definitions are inlined so this frozen chain entry
// does not drift if the actor's types change in a later version.
module {
  type FamilyStatus = {
    #NotLinked;
    #FamilyAdmin : { familyId : Nat; memberId : Nat };
    #FamilyMember : { familyId : Nat; memberId : Nat };
  };

  type InviteDetails = {
    familyName : Text;
    memberName : Text;
    memberColor : Text;
    memberAvatarEmoji : Text;
  };

  type Family = {
    id : Nat;
    name : Text;
    adminPrincipal : Principal;
    createdAt : Time.Time;
  };

  type FamilyMember = {
    id : Nat;
    familyId : Nat;
    name : Text;
    color : Text;
    avatarEmoji : Text;
    role : Text;
    principal : ?Principal;
    inviteCode : ?Text;
    isLinked : Bool;
    createdAt : Time.Time;
  };

  type MoodEntry = {
    id : Nat;
    memberId : Nat;
    mood : Text;
    note : Text;
    date : Time.Time;
    createdAt : Time.Time;
  };

  type CalendarEvent = {
    id : Nat;
    title : Text;
    description : Text;
    startDate : Time.Time;
    endDate : Time.Time;
    memberIds : [Nat];
    eventType : Text;
    createdAt : Time.Time;
  };

  type Chore = {
    id : Nat;
    title : Text;
    description : Text;
    assignedTo : ?Nat;
    dueDate : Time.Time;
    isCompleted : Bool;
    recurrence : Text;
    createdAt : Time.Time;
  };

  type MealOption = {
    id : Nat;
    name : Text;
    description : Text;
    proposedBy : Nat;
    scheduledDate : Time.Time;
    votes : [Nat];
    isSelected : Bool;
    createdAt : Time.Time;
  };

  type ShoppingItem = {
    id : Nat;
    name : Text;
    quantity : Text;
    category : Text;
    addedBy : Nat;
    isCompleted : Bool;
    createdAt : Time.Time;
  };

  type MealAttendance = {
    date : Time.Time;
    memberId : Nat;
    attending : Bool;
  };

  type FamilyData = {
    var family : Family;
    var familyMembers : Map.Map<Nat, FamilyMember>;
    var moodEntries : Map.Map<Nat, MoodEntry>;
    var calendarEvents : Map.Map<Nat, CalendarEvent>;
    var chores : Map.Map<Nat, Chore>;
    var mealOptions : Map.Map<Nat, MealOption>;
    var shoppingItems : Map.Map<Nat, ShoppingItem>;
    var mealAttendance : Map.Map<Text, MealAttendance>;
    var nextMemberId : Nat;
    var nextMoodId : Nat;
    var nextEventId : Nat;
    var nextChoreId : Nat;
    var nextMealId : Nat;
    var nextShoppingId : Nat;
  };

  type PrincipalLink = {
    familyId : Nat;
    memberId : Nat;
  };

  type InviteCodeLink = {
    familyId : Nat;
    memberId : Nat;
  };

  type SampleData = {
    members : [FamilyMember];
    moodEntries : [MoodEntry];
    events : [CalendarEvent];
    chores : [Chore];
    mealOptions : [MealOption];
    shoppingItems : [ShoppingItem];
  };

  public func migration(_ : {}) : {
    accessControlState : AccessControl.AccessControlState;
    families : Map.Map<Nat, FamilyData>;
    principalToFamily : Map.Map<Principal, PrincipalLink>;
    inviteCodes : Map.Map<Text, InviteCodeLink>;
    var nextFamilyId : Nat;
  } {
    {
      accessControlState = AccessControl.initState();
      families = Map.empty<Nat, FamilyData>();
      principalToFamily = Map.empty<Principal, PrincipalLink>();
      inviteCodes = Map.empty<Text, InviteCodeLink>();
      var nextFamilyId = 0;
    };
  };
};
