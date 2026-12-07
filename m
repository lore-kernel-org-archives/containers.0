Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684207;
	b=H4bXL9GFtJXhrJ/YtjRpog1h6ssoMIDooPePT28ol1fBlIOQgnmpMvfYLb8NgbnV+fG+
	 vr68UpJA/qUim6HwYYvq4Ax8x05z+DKZQA2EZwLSUK9OpXREHdcH5hUhcNoJZ1bzQ/a02
	 Rkcaw5TDtpzndxMT5BKsk621g5BhpAcIHMle9yGCu77ayns5bjBHy23drS2hlPHGkkzGK
	 9MCLzfT5tvncxrl4x988zpK5prrIU2r+ek3Bss6MObRjiGxHik31AGy+eaAb79Kq2juis
	 RrTqzsTw793e/9fgOmvsuQ25E4jSnyMEVgMoxeCDf24TIV/mStvlBvzyJL69odx43kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684207;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qTHXdUeISM1Zj9Xuz6pDw8JZ8ffflBKhJdfdU1teVyA=;
	b=OtQF3zhHKtZZXPXmzyD5MmERx7sU/ksU7UI128P51+kBdhqXzEB0YDy0WeeOzI65f78s
	 F3x0Fm8i9X+KvjgtcJ0MZZl3KwL8NlRVaD8lXAPK8FYUnEumc3D1y91L+XxgmS/xrkfpt
	 cZwpyjWEXd9gzA5RujA7uTxIDuYmO3UiOnTBg95KX54aHrUFBiW16xNfJ7mXbCE3pe+24
	 XiqSF7QvtnKOpqsE32vzA3/pB98bH/yneVm5xejpaDQxGLp0UtS/YVf7syBb4HjPYFHx7
	 WgYVykhl4RIcqwCGIYVzpHK5hRaBgLSC1iAf7DfoFbldx3QEf5MNoOI+qg5j/GxjO4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRRkwtPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 42F87606A32D;
	Mon,  7 Dec 2026 22:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRRkwtPZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 67CA91F00936;
	Mon,  7 Dec 2026 22:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684207;
	bh=qTHXdUeISM1Zj9Xuz6pDw8JZ8ffflBKhJdfdU1teVyA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aRRkwtPZnEf7psmpQkoBkbCH5OSPEDEVn+kmwPQzDa+vwxZBB7fJSx2KeYtIU+fPA
	 qti5fsJT8+0GNf+Rdj1CM41fA8Xlepp9mI5OC4fGMOAvEkHr/0WKK4z4ImNUHmvTnG
	 tjOg7km6lUkJJxqSy5Fg/CYsmxR2zpAF2uOKdAXTphAK5jd0eIBJmCm6tn7qW4uGch
	 5Xn5t50XJEU0TUCSjup2GnBZR51NsBLsGx8uXGsjx7/9G56LU9rVfpJ/jGFufgyD0E
	 qSkdf1pgb0vEi4hcA4qv8isXDIGgXkw0gkDAEwj6/ZYqsi1VvnNZFLfrW8L8YtFT9e
	 vU+zib7fSR11A==
Date: Tue, 8 Dec 2026 00:56:43 +0200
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
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axc5q52-q8FOfBJG@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-29-jarkko@kernel.org>
 <axcOa43CJu14IM6S@kernel.org>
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
In-Reply-To: <axcOa43CJu14IM6S@kernel.org>

On Mon, Dec 07, 2026 at 09:52:15PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 06:40:41AM +0200, Jarkko Sakkinen wrote:
> > Add a page that pulls in the existing runfd kernel-doc, describes how
> > NS_SET_IDMAP, FSCONFIG_SET_RUNFD and MOVE_MOUNT_T_MNTNS are used to set
> > up a run, and link it from the userspace API index.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> As the next step I will reintroduce kselftest because only now it is
> has an anchor, and I know how it should be in order to make any sense.
> 
> It'll be a model-based test with randomized runs and printed seed for
> replayability. I'll figure out a common sense model that intersects
> with the majority of the runfd.rst constraints.
> 
> Then, idea of runfd() will have implementations:
> 
> 1. The kernel source code.
> 2. The specification.
> 3. The kselftest model.
> 
> The invariant is that they must be always in-sync while still being
> fully decoupled. Redundancy is good if it has a different viewpoint.
> They essentially give the rails for a long-term feature life-cycle.

This is around the ballpark what I'm talking about:

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/tree/tools/testing/selftests/runfd/runfd_test.c?h=runfd

It's not yet cross-checked with the spec but I think it will stretch to
that.

I think the kselftest is pretty good:

1. It's written in C, which is a better choice than Python, given that
   this is CPU-only race-sensitive feature. I did not know what I was
   after with kselftest, which made it a moving target. Now I do.
2. It has an object-oriented clean design to support better test model
   building, and clean rollbacks. I.e., it is a test suite that is
   implemented as it was real program. Each failing case tests also
   recovers from the failure and provides more depth than a
   traditional unit test in this sense. If the current snapshot
   does not, it is due to be fixed. And overall recovery is a
   constant target for improvement.

   I.e., kselftest is not filled with "do_foobar()" type of procedural
   rot and collapses to asserts as error recovery. I consider unit
   tests harmful for the workload in question at least (actually
   would want to say overall).

   To summarize, the kselftest is doing best effort on "how it would
   really work". It does not substitute real workloads but is still
   pretty great; and extendable.
3. Still, only 637 lines of C. As a design decision I avoided comments.
   I.e., if it turns out like a mess, I rather want to refine the
   harness architecture than add yellow notes.

Br, Jarkko
