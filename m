Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125939;
	b=v4fRYtIfLkc77cQFDrRGesLm7EZEVf7F/wmgHwfQi3tDYB2wkwf0EplI/K7CR93IiOwT
	 2qskY3YpM3sMSsvAEjjKfQaPafgAahc/m/CHuK7DFURnfiRU1X+/nSbrEALw6CyG6ZwIg
	 l8tjIkp/75o6aB0Dm2Q0lbDZmGAj7Rur44t1Iw0a/26HElyaSAdtd1eurtc7bNH9XcxUk
	 S3LCJG/2j0e49dGanYTlAOvT4b6mmSMhNeaE3N+lTZkRycxNZyD4VXGZMxLsPiVJD668u
	 E4vUicgjVQd4KWRWcjoTTZAS1ycMovYxvcqKs4ZZTPlAExY5XLZehwAM9gMZoscXyiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125939;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QAs3b5EY/6sYuaIqRuWJ5bfdRxKHZl4xQRjAxjbkJoI=;
	b=opYyXnfAPZ9u2sSVjHmWTUZ7UDiJM8651DBUaSoru86yM6RlHjLGn0JJGpr3OwdfDEq8
	 K3qjW4VM3Wd+Hay+cZEVw/fJaA7ie2s0OrlranCUJeVjm5b57+ovrVIeP5lb8gPkxxg0B
	 ll1Be8PE0Fc0yxZ6w80YnmMC7vuydxihHNVwJhfOajmgoh+eI5OMthikgFktAYqDtKuEu
	 eI77qx9wE2Kxy58RZ6zLIrK56URXZfRz6W9xwnh8tDuxNpbjpIJpWuLS8oTGbYvxbQarU
	 9ntLn7QJeD1Y0SQDRNdbpx+5q9sNWpJ7QNXYzYwmWzdOShJoD1b5JzRDfC/zzUb/88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcFRa1ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500DF606A31A;
	Tue,  1 Dec 2026 11:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcFRa1ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1D01F00893;
	Tue,  1 Dec 2026 11:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125939;
	bh=QAs3b5EY/6sYuaIqRuWJ5bfdRxKHZl4xQRjAxjbkJoI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KcFRa1agwz1aX3UoLGJdvlEy1tNexav80PiDk/h+EuCPcOgTUbuDqfupQA9DR9Fra
	 9lHgvOMxyHrzXwl04Izlrq2fg+UfchVerLltZ8o2OJ7UtKodmSsd0KiqKyxwrpj9Al
	 6ZFPUtyw0UD3ooLdvjLX1pVgcvo/A+TP2wQq9LtXlXxUpInP8H06+Vl+bz48twotHR
	 78LlqAOdSLRU1VP/dY7dT5huLmMbJ17X9ZNbdwyisumudf232hCrvUse2iONid3lpf
	 Dc6VR+BQX5QILYGQq8xrN8cYFR6g2NPeHraPJr9Q2TVQSAv/qG6LevUTLDoP3z1bRN
	 ugL1yeAV8PjrA==
Date: Tue, 1 Dec 2026 12:52:09 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andy Lutomirski <luto@amacapital.net>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com
Cc: Andy Lutomirski <luto@kernel.org>, 
	"Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Singh KP <kpsingh@kernel.org>, 
	Casey Schaufler <casey@schaufler-ca.com>, Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, Linux API <linux-api@vger.kernel.org>, 
	containers@lists.linux.dev, keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
Message-ID: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>

On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> We add a new LSM hook clear_nnp.  The logic that one may only use it
> when unsharing userns goes outside LSM (because there is nothing in
> the hook that indicates that userns is being unshared, so it can't go
> in commoncap).  Apparmor implements it by only allowing unconfined
> tasks to do it (and apparmor devs are welcome to change this policy if
> it becomes useful).  selinux adds an actual new policy
> PROCESS2__CLEAR_NNP.

Sounds decent. It's fine to add the hooks later.
Send that soon if you can. That doesn't need to hold up the other stuff.
