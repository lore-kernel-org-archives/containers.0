Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915701;
	b=AWeR3MD3Ua8y/Lg/tm7DxtxvbEyVrMkLWzztOWDYhJR8ro5S0B+rp5K3zaFuAUspqCjV
	 /hYITW1gAiX93gJFnUbsEMaVLeweFoG1MEFwYq5zudY9UKlsKzUGgWAMO5tDnU+D2ZSQ/
	 Myq8QPQ+WddK0SFl7jgzACvxCEizybjwzOL7SagBax18tkLXdrclqy7aH0OrOF5RtrzPb
	 RQd9XDKizsu347hIkbs7IvwiJ1vALvsTpQSlOVVVKlPZw32V7mgo69VdEyhBMApWKxPej
	 lBINyuXb267IZ3q0/E+10Ruxn+ojdsWKGksi4B5xBbx/akNzqRDYjkedm4O5cFuLnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
	b=rXtZ+UK+ZZRSfdRBYDCfSGbSW/2dGAMY4z+2Fd9WGVe0Bhliwmrbe6bVLC/qgsmxLkvR
	 8sLk9n8Ip00YMi3EYRJhjO5Twu2AJ13NvoeboYH7QRm8evDR0GqZFHxLaWzBNJCruskZJ
	 I6c9yEcwPplFDZ+SEYGpJfY6lNGh+o62KHFuLrhCy9cu4KjB7Ye3cYqXJRUqfruxWo9wm
	 oZ1KCwCS+AggbaeTfyvgTf4gRZfwYeevkBwDkigPMQ1MqGkd1oRvafS/3NIcVhsRARmOG
	 Ev+kArOwH1KqPnv8V1oVhrQG/FyBZoas9iII+/ad8pJU1CnRbK4r6lj3v+883WA8h/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rTpVIpFY;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90F1606A334
	for <containers@lists.linux.dev>; Thu, 10 Dec 2026 15:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90F1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rTpVIpFY
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so3217419c88.1
        for <containers@lists.linux.dev>; Thu, 10 Dec 2026 07:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796915700; x=1797520500; darn=lists.linux.dev;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=rTpVIpFYX/9iJreiUE5i1WY9Ed77X9k5sAF9MysFV4dqC/VRGKpf4pdV5UnL4XqMgM
         ALJZL6+I+LgrRFsbR3YE7rMeVXAa9ag0F1hrzgCgwBQWoallfz2UWeJwg8EEWEAinb35
         OU/dzaUxeeiypdwzQ42qfgV/xgTU4ogwomN9+QBKcMkNj5vRrshBBRlDSEdwUUzfWDkv
         YCZn5DS6u8B7QaBTq9FoSDS6npFjYxcUpMtb58iPhYb3Zp0doHVNX3LY76uuTVI2mzNP
         GeFUmaxIzTPZfKI3fvPkE3bBDBYR/UyKI1PJo+6NxGTJyS10xlmQ2KAxo+mtZZaT+s5X
         tC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915700; x=1797520500;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=N+//TCfV7cRJXTG9j4KA2zkdkeCiBH+1jPbeOBub+UGRTABzxFvRo7xWhAAAPikepY
         7MTKMU4Z2OrkPTIwuVs+2X4qpBVNrK4QXkjH7eUDs56jZxJ9z9rOELVLiqywwsCzltF/
         eto3EgxQhUUFcYVIggSYtuqHme1DQgJD3PphwSFYL8pcdepXSaXWNTaiWrsGikXQwyYE
         8s6Fz6gNIN9KqdF+uk/ZpbXCpd92WAnYrh48DAo1BJAutj2t8IX9Gcjv0A1poX9ij8dU
         h2p/tn36muGvhaBYIJrbaHfm+B1nBp98IJ4JkiWNIZXiVbu/ZtYduur5oG4jJI49SpH1
         kmfg==
X-Forwarded-Encrypted: i=1; AL+hErGyy92cdIQFdTiWiGrZbCVUNSyPqeaz9noXZz9Q1b6KSVkcAgB/Al58AQPG8MMMTgf22nLmMty4UTtp@lists.linux.dev
X-Gm-Message-State: APuU4Z9wIompqdSgNaSWqqSUQEdIFJIjdxNcID5HDd3qS5dVLkjrCS+d
	VAc3yGMN0s/OWYSgQe08eawwJcxuYkLZxyBtVjFw0iaRyVSBTkZpio0ChpIKXwl9LA==
X-Gm-Gg: AZFdTZejjO5LC5NbP8lB3D2DkWsF3PKup1Vtye8qBsRH9P0zNgfXlwDVkumX+serY5a
	FokIDGh68VL2yr5oTaKswYdDDNbdFr6J6IKHSfIDS9w215bPlLYMGyXMv67eBBstkdgCrBHuw+v
	dAckXtTORJgISV8Na4x8IrXWutc8LJVdrMFMJQbQiRIA8XA5B/rAai04XtaPgei0fzUwkrnNr2S
	hxe4dTOuWGNToqLZTWe1rkt6iJk+OqBMP99L3yZ8jmTutVHJMebeHXmaq+Av6LWatnpKbKXt8di
	dNNjv6s04mbchaxKFR3co71Jkv68dfvrsKsLf8jxW+CLNFZ1Gh9ffeu4xFgv5nTB9U2hL5uuhQ9
	ddRbuJ+c/ezFqJmfyNMLJYmdWohMOZWZFXY5Msikon10y7/HFmrLZDhVsOvCPqnvhruYVh+P15d
	1cR6U4EtAhn/n8nR5e7Y62CjrwBc2IzGxFm+4Q9xtZF4tT9dPHuVn/I98/Dnags12EsgHRpyKl8
	cqRBtgjgFJ44CpIBuRsLbgvBe9oeQ3LGUzDfzVGXJZq3MqYGXOSjyhtVJCDaYn/M6mx3cp8gXRo
	qLcTJ3rcX0X7ZMMnsslmZWPRQJg4PbgIWKbWLUOvlBpDyQp5GwvicepdnWhWYSDt1enBuA==
X-Received: by 2002:a05:701b:4246:20b0:15d:fb47:4268 with SMTP id a92af1059eb24-1b5fe8a361emr5260446c88.21.1796915699610;
        Thu, 10 Dec 2026 07:14:59 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm18680157c88.6.2026.12.10.07.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:14:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 10 Dec 2026 07:14:46 -0800
Message-Id: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
To: Christian Brauner <brauner@kernel.org>
X-Mailer: iPhone Mail (24B156)



> On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kernel.org=
> wrote:
>=20
> =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
>> I'm thinking that this isn't a problem (except with LSMs, and I have
>> that covered).  So I actually suggest relaxing the rule so that
>> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> allowed, mostly for consistency.  (I'm less comfortable with it
>> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> least the way I've structured it.)
>>=20
>> What do you think?
>=20
> Yeah, that sounds totally fine. The caller owns the new user namespace.
> Which means they have CAP_KILL over everything. So they can already
> kill(2) whatever autokill would kill.

I feel silly :)  I came up with a far more elaborate argument that the calle=
r could still kill the target, but yours is much more straightforward.  I=E2=
=80=99ll update the comments and such and send it out.

