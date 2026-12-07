Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674149;
	b=zKVvc8aJfIQPzRn+ejMB1c63BXTXNkWm7bqutSR2zhSj/rFDlhCXUqKBP2ooDXwCkuch
	 7UpiV7bUPgZ9P6XW0TS0yJHzBTkrGH5Kkw2h3pKfbD9B3bjN09pMrDqu8MWVQlba9emYP
	 fOm/urrg14Q87PQe0Eix1t1SKA3J7s9rfsYXq+wr3YPVIyGXTt54UwPSU46uFpQB88WO3
	 0ix43qFs+PKxrOBDouZLE6Ps6Tp2zBHJbktebe04cg/iDJJB93wb7kZbesm9gih6GARYD
	 9SydJiZrXQGXhUAj3fQSI8juHyd/1DoaCqF8wyGvPS501ntE3WKnyko2ACfxDO/XYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674149;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/JBKb+KTlxpMIiEM2QpHeTMmQZzOYRdGvv17FciAkLI=;
	b=c0Ci3ikD/dUSFyej1x67qzJjPwPCoEp9AUlTJpKe42/Wzl19YqW4EgsCy8rz4PKbn+Et
	 9VTROpptGaNc5pdmruct7NHSjpQka5jo7GsmsVSM5qngJtkhTMwyIcyjo0X8n2zZeEnE/
	 5AkCo8MJ0abEm1lfFs7UYIuHp6M9PdNT2yBBTjXzhqGsN7yTuFryKXgOITyTFKLjeDbJt
	 AiyM+j76dOJ9YlUzMFM/SdU7/UlP083XLKD/B9eT+3EZefOsvnKUvhXR4ksw5XqOQHxE1
	 +Pww6U3yooUD54VR4eVbFfvebcMauFLlIxQo1sWdr/9lAleyJStNObHnfuKegyYTH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/jm0uHS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 267CC606A31C;
	Mon,  7 Dec 2026 20:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/jm0uHS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 417C51F0093B;
	Mon,  7 Dec 2026 20:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674149;
	bh=/JBKb+KTlxpMIiEM2QpHeTMmQZzOYRdGvv17FciAkLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T/jm0uHSyWFRmgDOu8fHY7d6S6i334c2vXwesvKQegQXzd/5+dSw1jD13XBx9RiL0
	 qZS3q+pMQmQ0qxjPPUaZ117DFY/q08TPFp2OIcmmYPbqDb83ZTrdpyTTLPCjWeSLbk
	 fNsKDY425enwOMrpG89XPb5Vn3dRpU5qNMhyTeBtsLMZFQ0ELGMgHGDmbM5qZ/Bh2I
	 bI2sTNb/lbzTvhuwElpoBWLgQKsj2zn/UIy4H6CK6jRGJUZZsau3IBhcRxkR6DPZD4
	 a8bqDYiqn3OyVTUyC1FKnb/vphT0EL7Pk8SpctzGTNcAclyv3DhxZfUcUAKatBX4Bz
	 YYprS3NOeL9Zg==
Date: Mon, 7 Dec 2026 22:09:04 +0200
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
Subject: Re: [RFC PATCH v11 21/29] fork: Support CLONE_INTO_RUNFD in clone3()
Message-ID: <axcSYFV-Cjia8tPy@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-22-jarkko@kernel.org>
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
In-Reply-To: <20261207044042.3902629-22-jarkko@kernel.org>

On Mon, Dec 07, 2026 at 06:40:34AM +0200, Jarkko Sakkinen wrote:
> Multithreaded userspace daemons cannot call setns(CLONE_NEWUSER) or
> safely mutate process-wide filesystem state in place before spawning a
> child into a target namespace set.
> 
> Add CLONE_INTO_RUNFD and struct clone_args.runfd
> (CLONE_ARGS_SIZE_VER3) to spawn a child process directly into a run
> whose root mount has been installed. Transition the run from
> RUNFD_NEW through RUNFD_STARTING to RUNFD_RUNNING for the first
> process so it becomes PID 1, serialize concurrent entrants on waitq
> until bootstrap resolves, and admit subsequent callers into the running
> PID namespace until teardown begins.
> 
> Derive child credentials from current, require CAP_SYS_ADMIN and
> CAP_SYS_CHROOT in the target user namespace and an ancestor active PID
> namespace, preserve caller umask, reset dumpability when exec_state
> originates outside the target user namespace, commit time namespace vvar
> mappings after copy_process() succeeds, and look up the live mount
> namespace root. Call security_namespace_use() for each namespace of
> the run that current is not a member of. Restrict companion flags to
> CLONE_VFORK, CLONE_PIDFD, CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP,
> CLONE_CLEAR_SIGHAND, CLONE_INTO_CGROUP, and CLONE_NNP.
> 
> Keep the post-allocation PIDNS_ADDING check under tasklist_lock: a
> teardown scan between PID allocation and publication can miss the
> child. For forks that cross into a different PID namespace, also
> check the ancestors because the caller may not be visible to the scan.
> For same-namespace forks, rely on fatal_signal_pending() for ancestor
> teardown as before. Reuse the ancestor check in runfd.
> 
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

My current standing with clone3() is that it depends:

1. If a container is a task_struct with extra jingles attached, clone3()
   is actually by force majeure way to go. In the case runfd(), there
   is nothing but task_struct's. Some of them are pinned with runs
   but they are still task_structs.
2. If a container is an object that is not a transmutation of a
   task_struct i.e. but instead a parallel entity, using clone3()
   is by force majeure forbidden. Then it absolutely makes sense
   to have something PIDNS_EMPTY.

What is quite interesting neutral observation about Cells and runfd()
and somehow intriguing is that they are completely disjoint. I.e.  you
can have both features in the same kernel image without them fighting
with each other (tested with few minor tweaks). It's just fascinating
how you can end up from so completely different angles to two different
features aiming the similar goals with no much at all intersection.

Considering just how complex both are, I just think what are the odds
of this happening but that's how it is. There goes my lottery...
Anyway, for what it is worth you could have them as independent
defence layers too.

That proves at least the claim I originally had i.e., that I'm not
doing the same thing as Cells BUT without weighting over another.
This is actually really favoring property for both patch sets.

I.e., just formally speaking, I've not formally stepped over anyone's
toes ;-) I've done zero lines of code of that. Weird.

Br, Jarkko
   
