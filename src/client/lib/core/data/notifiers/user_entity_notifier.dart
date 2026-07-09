import 'package:client/core/data/entities/user_entity.dart';
import 'package:flutter/material.dart';

// will gerenciate the user entity
class UserEntityNotifier extends ChangeNotifier
{
  final List<UserEntity> _users = [];

  bool _isinDatabase(int id)
  {
    for(int i = 0; i < _users.length; i++)
    {
      if(_users[i].id  == id) return true;
    }

    return false;
  }

  List<UserEntity> getUsers()
  {
    return List.unmodifiable(_users);
  }

  UserEntity? getById(int id)
  {
    UserEntity? user = null;

    if(!_isinDatabase(id)) 
    {
      return null;
    }

    for(int i = 0; i <= _users.length; i++)
    {
      if(_users[i].id == id)
      {
        user = _users[i];
      }
    }

    return user;
  }

  void append(UserEntity user)
  {
    if(_isinDatabase(user.id))
    {
      // nothing to do 'cause we already have it,
      // and i don't know how to treat exceptions here... in flutter
      return;
    }

    _users.add(user);
  }

  void remove(int id)
  {
    if(!_isinDatabase(id))
    {
      // nothing to do 'cause we don't have it,
      // and i don't know how to treat exceptions here... in flutter
      return null;
    }

    for(int i = 0; i <= _users.length; i++)
    {
      if(_users[i].id == id)
      {
        _users.remove(_users[i]);
      }
    }
  }
}