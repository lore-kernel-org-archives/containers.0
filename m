Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605588;
	b=NqieOkp/7GLi2fLZ+Ku0AzZyRoZVsd7uIkA9FT3k3Wsb1LMImJn1VI5Cy00SpEqwwYrZ
	 qI6O8pMcFeo+OpbLy8c7b2tm8obOObgQ+Iv7VXYssLxYnNy4IlM+RqHlVtcxcXRERbGz9
	 mkrNs98Dp7gu0hifor9Z3gr7sRZ5iEdY3E+9ksWHfrpDoh2B7ykcsiQvQVaEWIFQuPRNY
	 d46vjUSgnNbQ1ZtEunrQ1x3KLsBshXUlVzHfI0Yp2qV4Ubg9K/wkBOBmn7gXPy+EAM8GE
	 asrnSELL29+2hxM48mUFOkL7Zb4xCbu6srxg/Oy0YenTS+9K2Ra1ksGZMqBe0IfoJ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605588;
	h=Received:DKIM-Signature:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=euGw+jFx8B7W4VP1YRqubAkF4JNqd/FeGXBe3jDeI6s=;
	b=TcGM77HNeKlHbqWbIQVgBshpwkcINtW1rLnxvzDZcyd+LHKVE2uWTINYFqo6V0XDGlSV
	 jCOQR0639EnfJvO/Z7IQpFgry1RzVLo14k6mc7osMYEmBK7NCGxxVmMr3/+jbOe19jdwF
	 wGxzCh7OgAgNUwpjia8KbJAdK3kacgWCoVFfknaEEQ4HmkGJBhFzxmJVOHfMrxupHmh6k
	 8y8dEBjDudAoQ3EMZwJhzt8QOtERQpWqxKAl0XwO/rNt7G66s2jv7xbqnvI157viXr5tY
	 8ElDZjCvyz/jKLpAK40xfZwn55VyTPflp4R+e9blttirpqHjJwQas4G8TX44LSx2glA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqwRDHox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64E3606A32D;
	Fri, 18 Dec 2026 14:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqwRDHox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7E81F000DB;
	Fri, 18 Dec 2026 14:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605587;
	bh=euGw+jFx8B7W4VP1YRqubAkF4JNqd/FeGXBe3jDeI6s=;
	h=Date:From:To:CC:Subject:In-Reply-To:References;
	b=lqwRDHox7lP9GzNaBefCXI5G1Q8rmifx2Q8RO7XJ/2HgwefHKOawPaKWg0Uqqq7Nv
	 tA9oDULh6Tf/YQb2Gz/b6NLnR+tinLBSN5osmghQGtc3Gz7vCbL4lsMS3Oh9Pl9vQr
	 Rz7+hMORv2JbddbcyK9TITEG222QZCNCeDNlm10C7oPsOAwAFWn1/L34iOW9WyhM63
	 Jdybgy9sMYA5jZ3lrtPvXm4BFcYLv8vAwU1LsapdtwvPPY+P7xSaTNYWZAwzXy1R55
	 fDjQd9c3CRndJjGd3taATbyrE1HFgXDO96C4ojrbp1UxzLfa2a+ti0AtMaxXFJA7ej
	 uxtM4tkIVQm6w==
Date: Fri, 18 Dec 2026 06:53:06 -0800
From: Kees Cook <kees@kernel.org>
To: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@amacapital.net>
CC: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?ISO-8859-1?Q?G=FCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: =?US-ASCII?Q?Re=3A_CLONE=5FCLEAR=5FNNP_=28Re=3A_?=
 =?US-ASCII?Q?=5BPATCH_v2_1/4=5D_userns=3A_int?=
 =?US-ASCII?Q?roduce_capability_bounding_set_for_user_namespaces=29?=
User-Agent: K-9 Mail for Android
In-Reply-To: <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner> <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
Message-ID: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On December 18, 2026 1:20:35 AM PST, Christian Brauner <brauner@kernel=2Eo=
rg> wrote:
>On Thu, Dec 10, 2026 at 07:14:46AM -0800, Andy Lutomirski wrote:
>>=20
>>=20
>> > On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kerne=
l=2Eorg> wrote:
>> >=20
>> > =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wr=
ote:
>> >> I'm thinking that this isn't a problem (except with LSMs, and I have
>> >> that covered)=2E  So I actually suggest relaxing the rule so that
>> >> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> >> allowed, mostly for consistency=2E  (I'm less comfortable with it
>> >> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> >> least the way I've structured it=2E)
>> >>=20
>> >> What do you think?
>> >=20
>> > Yeah, that sounds totally fine=2E The caller owns the new user namesp=
ace=2E
>> > Which means they have CAP_KILL over everything=2E So they can already
>> > kill(2) whatever autokill would kill=2E
>>=20
>> I feel silly :)  I came up with a far more elaborate argument that the
>> caller could still kill the target, but yours is much more
>> straightforward=2E  I=E2=80=99ll update the comments and such and send =
it out=2E
>
>An LLM might be the only thing left able to understand all the reasons
>for why X holds privilege over Y=2E ;)

I'll go dig through the thread, but I think we don't want a way to undo NN=
P at all=2E The whole point was to make it permanent, and a lot of the secc=
omp and LSM logic is predicated on it being irreversible=2E Why is this fla=
g needed?

-Kees


--=20
Kees Cook
