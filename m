Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620333;
	b=zGPndJgiU1gIpgPpRTHOWVH6XLie+oa0iojFPcb2t5b2GoXkWKM/iSeI48z25Ai+PM5f
	 YW/RvnmqVHVq6Nag0H5IRJvTxVovrEXGW4rTEpy3wZpLJK0WiVgWKu+GkDef/C7mc7BG+
	 GB+CDVD1UQ4uDnM1mMZPKNOpdUKK1xFCrWyFz72pOMpFSC94t5VNzKPJ1PAIyTRPBzIuT
	 OIXwo3aapcYJtEGcRQ4vg6uQgPEZug8sWIsdU/mBwVVD4rdEBpaMpTpBm4+5wsl8hOKyy
	 AvRX8oreh8fI1E+sJC3bARCBz++pzKiQZ8TZ3xzyViFP1ZGgrEwwQ1Xi1j5q0FJ0VMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Al7jsef2XL+qCyd6ojpj9mBPOijHG5S80InYOQCoap0=;
	b=AFuY5Qhz44JW0tbugxPYzNlBbExcrJHWCZ5t6ystbhSpfQzZv0PU0IFiODno3aLfP5Ej
	 Puz6gQh6Yh8WjruzdjA2d743GStyJwvBYgkI00dfEr/YGi/CmwxDxSosOq0F92bb2hyg1
	 wb+WHcYis1qlpNt4bFqc/71YNu7bd8xox1O7PpoanZW+JsIqylTPlqjT4rQ33rinKu0x+
	 /GahbSa8LE2YFBB1vCjJaf2Uiw3KG9Ur3nlYXy1YTeYSSMyf2d4ccFnBmR7Nm6bTEf9BD
	 0/vqWLnMLhgNXdU7NrZG74yGeqPQ1SclXoHIP2A3EQ62VAgHU+j3qkTPN8HIT2v1sJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+ZzazD2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831F2606A32D;
	Fri, 18 Dec 2026 18:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+ZzazD2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AE901F000D9;
	Fri, 18 Dec 2026 18:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620333;
	bh=Al7jsef2XL+qCyd6ojpj9mBPOijHG5S80InYOQCoap0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z+ZzazD2IkK0b5cinmoQXN9rjAwyuGdxaBVMB09fNpcA3w5k8LBH8uFUq9XiF3sxr
	 Tuz+nlmMuMZjB0jmWSWSAgJTq4jD9LQ/VoinDgCoJbgVo5GCuuec+JOIjU8kPDzqsK
	 wLtLzHGdeDJWHlsm3TonQOHAwpVKdbFXjvLIX1bGPlJyryMfi4PGF9aeHB2Z5cTAzd
	 P60No5CIogs3o63DwTcdIzYhvTsKuLu9eD8yQ1dgri3TUXq+xykrnOU65AcCzHL7bw
	 gMeIMyQfMBQbxTz954TALtm0lAKmg7Iv7pwaWkGqMOhb8n0R3DAv+aTPJEEXxy+282
	 eszfECYvRG0ag==
Date: Fri, 18 Dec 2026 10:58:52 -0800
From: Kees Cook <kees@kernel.org>
To: Andy Lutomirski <luto@amacapital.net>
Cc: Christian Brauner <brauner@kernel.org>,
	Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	"Hallgrimur H. Gunnarsson" <halg@google.com>,
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Singh KP <kpsingh@kernel.org>,
	Casey Schaufler <casey@schaufler-ca.com>,
	Linux FS Devel <linux-fsdevel@vger.kernel.org>,
	LSM List <linux-security-module@vger.kernel.org>,
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
	keyrings@vger.kernel.org,
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
	linux-kselftest@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
Message-ID: <1797617882.e1a12170592c97ac@kernel.org>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
 <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
 <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
 <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>

On Fri, Dec 18, 2026 at 10:10:51AM -0800, Andy Lutomirski wrote:
> But giving Docker and Kubernetes an escape hatch where the whole host
> *except the container manager* has NNP set seems even worse than my
> patches...

They run as root with all capabilities on the host, though. NNP wouldn't
take anything away from them, so I don't think we lose anything by
leaving them out.

> Would it really kill Docker and Kubernetes to get with the program and
> start using userns?

Indeed. :) Do they have any roadmap for that?

> I think it's entirely reasonable for a container
> manager to delegate the uid mapping to a service.  I think it's not
> especially reasonable to delegate the actual creation of the container
> to a service.

Okay, fair. Rootless Docker starts its containers from a service already,
but for Podman, that'd be a big change.

> 1. Have nnp-light, which is like nnp except with an escape hatch like
> in my patches.  (And maybe this doesn't even need LSM hooks.)

This seems better to me, yeah. NNP stays what it is for everybody who
relies on it, and whoever wants to cover an entire host can ask for the
light one.

It also works in a quick PoC, on v7.4-rc7: a second flag that exec
treats just like NNP, and that CLONE_NEWUSER clears in clone(),
unshare(), and setns(). That's about 15 lines, without any LSM hook.

I think you're right about the hooks. NNP needs them because an LSM policy
may rely on it, but nobody can rely on a new flag that's documented to
go away with the next user namespace.

I'd want two things from it:

- A name and a prctl() of its own, so that nobody takes it for NNP by
  mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
  would keep reporting only NNP.
- It doesn't count where we ask for NNP today, as in seccomp, Landlock,
  and io_uring.

With that, I don't think we'd need 2 or 3?

-Kees

-- 
Kees Cook
