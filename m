Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912362;
	b=RoBNxqCIPAG1EtJ7ormzfHzhbvb+8XPmjjSHt1DihAkgLtDhMg+rO7+NsauVlFnMucce
	 8DVI9D3QnlPOlPiEmjfHPOdCT3BcxxySD0C6d+xZS3yE22/BC2C/tHD7gNcHzGS/cyJNo
	 zuxpYz5X7KzVWYAAQKFvsA8yD3TeE2DkpBXEGjayg8xQYrdOeNoDrWOPEr6aLuY7/283x
	 80kwV9GIN9d1W9xcQfLVe7w1kE8xASyfyR4BMspcLzrwk0JgJlrtqUEzz05vUyqCgGqSr
	 VK4mvWZz4F2+0UIoFrUWLZc/dZ87dKjNpxdYbfyOcQyOWh3NiIQYeU5sCN/Dr4rw1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912362;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xtvBFmsveVa/NodLZhMmr5ifOJnuYYeLu7g2lhgV1eU=;
	b=kFt+3s3kvWLyPO0UsEzI+3aNz81RKpn6YNjMBPnfZO7pwnG7a3CJroa6u/pbCzSVFpRw
	 ezeRDss+8S0toukk35UsfHUDQbX4E495xsoDQnN2jGG4/DNMMCyRtAyh7U8QAmTzFxLcb
	 MlivcOixw6IUPEsSyaMdR2p8okgyjGcXfh5NZNc0eWFlOo5jwsTnFkfJWLuQ7ylCfYBzY
	 oqz3o3waQuVzNvGFgQQan3UAVBXb4KnBLsvJrh46+5h/7aW1bY40Mb7MCZeZyjMKxv1C8
	 rq+XcnHo//Sf4GwR91qzb0cB7lhzAAc1JZtkt4RSDJIGIO3J8WLC1D/suYh+d2X/c9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJXTLURO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719CA606A327;
	Thu, 10 Dec 2026 14:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJXTLURO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FC71F0092B;
	Thu, 10 Dec 2026 14:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912362;
	bh=xtvBFmsveVa/NodLZhMmr5ifOJnuYYeLu7g2lhgV1eU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EJXTLURO9fIsZKeJ0OPNS98fc6v2ZRNXFnbJ+sPWU2nx9o6Qym6xSgHO0uNy992be
	 dQjCia+G7RM2Pb12be+QbAWu26qBOrQmVhY4gZwNlXgsjO5Ktj/I8OajhOYJDQx8Dy
	 L3jdRNRl2miG/h0NMLUj6mYIrSr4I8cKp7u3siJK1PB3HyLiZhdO1wTHbVBRoyQLCw
	 AKc1oNgmJsbRk9RyBc1H8oO0etF6dBPgq74arMYhWuemiV6YKrMH1sCMTXnt3IHUyA
	 Ln4ekIZO4QNCLR/FTzVyo/GSAgCqcdVG9XoXmB0y9yEnwS6A+9guzSpYsGAj7eejhP
	 eM1kNC9YTH65w==
Date: Thu, 10 Dec 2026 15:19:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andy Lutomirski <luto@amacapital.net>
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
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for
 user namespaces
Message-ID: <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
 <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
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
In-Reply-To: <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>

On Mon, Nov 30, 2026 at 10:59:47AM -0800, Andy Lutomirski wrote:
> I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
> new bit using the existing capability system is straightforward.  I
> suppose we could say that CAP_SYS_ADMIN also grants it, but then we
> have sort of the same issue as with NNP: there is lots of existing
> code, including things that will live in containers, that wants
> CAP_SYS_ADMIN and won't know how to handle having only a subset of
> that subset does not involve having the literal CAP_SYS_ADMIN bit set.

Hm, it is what we did for CAP_BPF, CAP_PERFMON and CAP_CHECKPOINT_RESTORE
though. CAP_SYS_ADMIN keeps granting everything it grants today and the new
capability grants only the subset.

This means nothing that runs with CAP_SYS_ADMIN now changes. And code that
insists the CAP_SYS_ADMIN bit only breaks if someone hands it the new
capability instead of CAP_SYS_ADMIN. That's an opt-in by whoever sets up the
container and it's on them to make sure their workload copes?

And don't eprivs have the same problem, just worse? With eprivs a task
has CAP_SYS_ADMIN and the operation still fails because some EPRIV_* bit
is off. And since nothing looks at the capability sets yet can tell why.
So with a split capability the task at least sees that it doesn't have
CAP_SYS_ADMIN.

> (Even people's fingers typing --cap-add=CAP_SYS_ADMIN will get
> confused.  I even have a script that does that for reasons that I
> consider to be utterly ludicrous.)

--cap-add=CAP_SYS_ADMIN keeps doing exactly what it does today though?

-- 
