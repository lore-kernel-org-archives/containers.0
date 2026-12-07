Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687438;
	b=fRV8LSmaPzUlX1i04ufJeafyPBHDacd6NuygfjoPi4EHPlxSSzM7vNaG3sFkYFJiB8/W
	 OJYokm04clLSoeVZzujKKsH6IMMp+5uKTCFPZqPCTCk+ZV7wtyxKbETQ9Zo0YCKrQyi6t
	 +Wcfzf4s1jWToiUnS+6FKQJ1wRA6pgcAhmaJar4vZwbA7qyqd+wOaJ9gSaHztKeDauwYW
	 IKbcoEtHqU3Ey4/Q21DMdWuv1fEoSgfLXiIlrTOPoyCalJzfNvj3MhFoLoa0lNA61h++d
	 mfs2bOquI7tzx8RwJyXt0c9QMUr9o2ctUzLLgbViuXFeqLkmeD3SlN5avSQmoxU7HHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687438;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mFCa7QeD/3wROWwAcAyE0vsUSVKGyukisqWHLZNwLaQ=;
	b=5QY36lxZuawm7FOwrB1McFOvycIzUKyWQHPWqj6QI2Nz/UwCtVmVFg0uOuWlNtsBHMLu
	 P4WCboRJJ54D0VhZeXyG2OFF7YKbbIU0GDvl3ZtodZa6hRAQqC1Vf3B1uNQG6+3W6sXho
	 AY7WQVqIfzInbeWgFN/XFBoQgRbCHXiwU4giyZiU9nNaULHBgDuTsFU21kGIV0vDg5DLi
	 FMptGVTz9SJ/Xh1uwONkX6wJpECh8DrAkhFJQ2OU/s6Uqik3HcnRbyeRkjVmV2UknpzT2
	 Mrk95PlHUwDmLuyvYfkYmW3uZcmP8K9g6Z8rKdLOoCBUywbxRBpytuyYdjotCJJTuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBQWOzlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 12D8E606A32D;
	Mon,  7 Dec 2026 23:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBQWOzlQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E286B1F0093B;
	Mon,  7 Dec 2026 23:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687437;
	bh=mFCa7QeD/3wROWwAcAyE0vsUSVKGyukisqWHLZNwLaQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YBQWOzlQ0G9LhWHDYdndx9UlilaEVLAYzZkrFrWFnH7yahnyliRLzSpfZoZpBnZ11
	 w1BbAcoZTuepRWpy13lghCltOVWW26guK9wy2Q3gUfOUlfOxDFvHlQg8PGNGlMTKZn
	 0WsAv1FTxr9FfDhN8H9d1fXvXylQ2d/dWn4ML4YJvGSRLkbsZB792TkFy3IW2z/2OZ
	 KY4J+VzW75mG3iXybcntJwCc6pynh5VW7MKT3xljUZCmDLaGzzkz4KdrhVYs3kG8sJ
	 bkCrpdblvqCxm6za3OrmMjkKbbKqn1znjll8HdrSdcM0jj529vVqjBXneyIvO9n7Xm
	 0jrPrAgUwxQww==
Date: Tue, 8 Dec 2026 01:50:33 +0200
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
Message-ID: <axdGSc8zaKpiUYSB@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-22-jarkko@kernel.org>
 <axcSYFV-Cjia8tPy@kernel.org>
 <axcTRvhNbcwpRFoN@kernel.org>
 <axdC6M8UwEnO5HLN@kernel.org>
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
In-Reply-To: <axdC6M8UwEnO5HLN@kernel.org>

On Tue, Dec 08, 2026 at 01:36:12AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 10:12:59PM +0200, Jarkko Sakkinen wrote:
> > On Mon, Dec 07, 2026 at 10:09:09PM +0200, Jarkko Sakkinen wrote:
> > > On Mon, Dec 07, 2026 at 06:40:34AM +0200, Jarkko Sakkinen wrote:
> > > > Multithreaded userspace daemons cannot call setns(CLONE_NEWUSER) or
> > > > safely mutate process-wide filesystem state in place before spawning a
> > > > child into a target namespace set.
> > > > 
> > > > Add CLONE_INTO_RUNFD and struct clone_args.runfd
> > > > (CLONE_ARGS_SIZE_VER3) to spawn a child process directly into a run
> > > > whose root mount has been installed. Transition the run from
> > > > RUNFD_NEW through RUNFD_STARTING to RUNFD_RUNNING for the first
> > > > process so it becomes PID 1, serialize concurrent entrants on waitq
> > > > until bootstrap resolves, and admit subsequent callers into the running
> > > > PID namespace until teardown begins.
> > > > 
> > > > Derive child credentials from current, require CAP_SYS_ADMIN and
> > > > CAP_SYS_CHROOT in the target user namespace and an ancestor active PID
> > > > namespace, preserve caller umask, reset dumpability when exec_state
> > > > originates outside the target user namespace, commit time namespace vvar
> > > > mappings after copy_process() succeeds, and look up the live mount
> > > > namespace root. Call security_namespace_use() for each namespace of
> > > > the run that current is not a member of. Restrict companion flags to
> > > > CLONE_VFORK, CLONE_PIDFD, CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP,
> > > > CLONE_CLEAR_SIGHAND, CLONE_INTO_CGROUP, and CLONE_NNP.
> > > > 
> > > > Keep the post-allocation PIDNS_ADDING check under tasklist_lock: a
> > > > teardown scan between PID allocation and publication can miss the
> > > > child. For forks that cross into a different PID namespace, also
> > > > check the ancestors because the caller may not be visible to the scan.
> > > > For same-namespace forks, rely on fatal_signal_pending() for ancestor
> > > > teardown as before. Reuse the ancestor check in runfd.
> > > > 
> > > > Co-developed-by: David Howells <dhowells@redhat.com>
> > > > Signed-off-by: David Howells <dhowells@redhat.com>
> > > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > > 
> > > My current standing with clone3() is that it depends:
> > > 
> > > 1. If a container is a task_struct with extra jingles attached, clone3()
> > >    is actually by force majeure way to go. In the case runfd(), there
> > >    is nothing but task_struct's. Some of them are pinned with runs
> > >    but they are still task_structs.
> > > 2. If a container is an object that is not a transmutation of a
> > >    task_struct i.e. but instead a parallel entity, using clone3()
> > >    is by force majeure forbidden. Then it absolutely makes sense
> > >    to have something PIDNS_EMPTY.
> > > 
> > > What is quite interesting neutral observation about Cells and runfd()
> > > and somehow intriguing is that they are completely disjoint. I.e.  you
> > > can have both features in the same kernel image without them fighting
> > > with each other (tested with few minor tweaks). It's just fascinating
> > > how you can end up from so completely different angles to two different
> > > features aiming the similar goals with no much at all intersection.
> > > 
> > > Considering just how complex both are, I just think what are the odds
> > > of this happening but that's how it is. There goes my lottery...
> > > Anyway, for what it is worth you could have them as independent
> > > defence layers too.
> > > 
> > > That proves at least the claim I originally had i.e., that I'm not
> > > doing the same thing as Cells BUT without weighting over another.
> > > This is actually really favoring property for both patch sets.
> > > 
> > > I.e., just formally speaking, I've not formally stepped over anyone's
> > > toes ;-) I've done zero lines of code of that. Weird.
> > 
> > And for this reason I can also say that I'm eagerly waiting for new
> > Cells series and can help on making it better because these are not
> > formally competing features.
> > 
> > It's benefical to pursue these orthogonal ideas further.
> 
> I think I got one model think of this now.
> 
> runfd() is an isolated layer and after more deeply studying Cells,
> it is a migratable envelope.
> 
> The problems where Cells hits the wall are:
> 
> 1. It's a mixed bag. With a better scope everybody would get it,
>    and then it would makes sense.
> 2. Because Cells tries to solve all container problems in a
>    single feature it is hard to migrate into, and will not fix
>    the threat scenarios associated with coding agents at scale.
> 
> By taking "isolation" and "migration" into disjoint pieces the
> role of Cells becomes quite obvious.
> 
> Here's an imaginary example:
> 
> 	int cellfd = cell_create(-1, 0);
> 	cell_configure(cellfd, CELL_SET_FD, "budget", cg_dfd, 0);
> 
> 	int run_app = runfd(0);
> 	ioctl(userns_fd, NS_SET_IDMAP, &idmap);
> 
> 	int run_sidecar = runfd(0);
> 	ioctl(run_sidecar, RUNFD_SHARE_NSFD, netns_fd);
> 
> 	cell_configure(cellfd, CELL_ADD_RUNFD, "app", run_app, 0);
> 	cell_configure(cellfd, CELL_ADD_RUNFD, "sidecar", run_sidecar, 0);
> 	cell_configure(cellfd, CELL_CMD_SEAL, NULL, 0, 0);
> 
> 	struct clone_args args = {
> 	    .flags  = CLONE_INTO_RUN | CLONE_CLEAR_SIGHAND,
> 	    .run_fd = run_app,
> 	};
> 	pid_t init_pid = clone3(&args, sizeof(args));
> 
> Please don't nitpick, I think it demonstrates the high-level idea
> reasonably well.
> 
> This way we can (A) patch the Internet, and (B) by pratical means
> get everything that everybody wants in much more stable overall
> construction.
> 
> I thought I was insane booting up kernel with with Cells + runfd()
> but this is what that experiment unpurged. I think this is progress.

Correcting myself: I was wrong about "asymmetric advantage" because it
would be formally impossible. I also quantitatively now see why Cells
makes sense, and why it is useful.

I don't know. There's been noise yes but for the overall good getting
so obsessed with this brought more good than harm. Do I regret
embarrasing myself: yes. Would I change the course of event if I
could: absolutely not.

The isolation problem has been on my lips for so long so that I couldn't
help it, and this is the outcome of opening the gates I suppose.
Sometimes crazy is good too...

Br, Jarkko
