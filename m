Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491179;
	b=R3fuGUWxPHKP6CtF5G+F+Q8R2BxDDhJqpGgW5tmAZR271F/h0yB4XoBidrx1fPKNEjUz
	 CqnrtCtur4MITzLWrKffjDxBvhazcw0lPV+ZfzKCPyIXVLwPIzDMJrEkwdJdHGg/UUK86
	 AOiAU0dmfLh0KxGbRFhX7p4tR0aywsgA6uZDADXkpgnsKe96ewc/4lBwZRQLZ/Mg70pt7
	 6qUumTIIiJGk3b+DMdEnJ4CIXV5CL2LGwzhqMImM/l1Hc1Ripz74LArxPT2agl8vYjE4g
	 1BrDUFcDCBxpPr8FJxm9F1GW89iOrgTUrki9O8Pkmx9fJAMebKWkIPKXMORjvGe+jrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491179;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aj8aBIiIVXUJTFUtOQZbeps84ZraZ0MyINj4FUZz3uI=;
	b=2tkReKj8LLLoTZGpuNau+kO+1Csn5XENah67v37/6WczcAQTCQpz7xEPjYKZTeJeEO47
	 Nc39eVdu3SLxumDKdTF7BiS9+Ntwr8Lk7qWmZbhhbOmqIrsmBYqNh30lRGNVHPCiRE1Hz
	 B550wi5A6oQlUrCkdHAK8sLW41WtwCrMqDq0V8ZWQlTUUG+X0FYRm71jbliBWHOQitu6+
	 gKzBz8OBTzpcywY5CafCF/sdkvChSP6XUuyMKe8Sn3uwu5LugFC/AmQFW4YLS2i0B2EIW
	 8UpOHrbPOJ9ueH6Ycdln3sEW1TjIiQE+NqEQlEOHOXWjfoqMpHyqS5YfC4lArfXmg/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHF62Uhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 33D34606A31F;
	Sat,  5 Dec 2026 17:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHF62Uhy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4FA1F1F00936;
	Sat,  5 Dec 2026 17:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491179;
	bh=aj8aBIiIVXUJTFUtOQZbeps84ZraZ0MyINj4FUZz3uI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MHF62UhyXQg4fxh81Y1fkBDwzthJBzs7iA/U2T/zzjVPxwPKXC0CK5vfuwqFLh4lw
	 ogTMhDJPgejWs5DebgnZvYrvnDjwJKUerulvHak1WSX01IiWYk4bQH0B//PoyMddDv
	 t0hXPPg0Lpac4ppnHVV6yvJzUG5bC7j6k+yF5kFcpJ+Hq8Z/ZcfPZgSghDhRwc4svp
	 8R8a5E/1veW4tB7CPld+Dtwwmwx24zEHXT4nnZ1zELQhlTF/AW8h090cGT5BTGpWct
	 SH358DEGnUGGwItcHjonPvQk7IV7Py48JhAgp1tsrfcjpU1qPnqRFa+rA2OMu1ByPD
	 wfPMNPdzbeWTg==
Date: Sat, 5 Dec 2026 19:19:35 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v10 00/28] runfd: Staged namespace execution
Message-ID: <axRHp_BTYeH7nDFg@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <axRCTbaneaPNOEBz@kernel.org>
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
In-Reply-To: <axRCTbaneaPNOEBz@kernel.org>

On Sat, Dec 05, 2026 at 06:56:49PM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 05, 2026 at 05:26:05AM +0200, Jarkko Sakkinen wrote:
>  > v10:
> > - Reduced to *SINGLE* new syscall.
> > - Rename nsexec_open() to runfd() and update the related interface names.
> > - Replace userns_set_idmap() with the NS_SET_IDMAP ioctl on the user
> >   namespace descriptor.
> > - Drop the in-tree nsexec selftests and package the standalone ucells
> >   runner in the Buildroot runfd image.
> > - Include the runfd kernel-doc in the userspace API manual and register
> >   the ioctl range in a separate patch.
> 
> LSM pollution is the next potential target of redundancy now that
> syscall pollution has been fully addressed.
> 
> At least these are low-hanging fruit:
> 
> 1. security_runfd_free() is redundant against namespace_free().
> 2. security_runfd_share() should be replaced a shared hook with
>    Landlock, which already contains an equal hook.
> 
> I'll address this and then I don't know i.e., need to see first 
> how LSM surface appears after these updates.
> 
> My goal is to squeeze this patch set around 2000 LOC but not
> sure if that is possible :-) A realistic bet would be something
> like 2300 LOC of added complexity but let's see how this goes.

A patch set could not get much more legal-safe core feature patch set than
this. It has back-trackable source of origin starting from 2017, and has
been ever only hosted by git.kernel.org.

I believe it all started from the input of a Netflix engineer at LPC
2016 that I also had a hallway discussion with. He complained about
having to spawn VM per stream. Soon after David's patches appeared. And
Netflix has switched to FreeBSD Jails since. I would bet that David
met the sam guy.

The progress has been moved slowly but steadily with multi-annual
pauses now a full decade cycle as LPC 2016 was at late November.

This is why a legit and backtrackable re-use is so awesome. No matter
what you start with, you're always on path from "more broken" to "less
broken".

Br, Jarkko
