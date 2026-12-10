Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907073;
	b=CHORP9riTlOAwEy9ejCTO6UyHwB6FMu2qYrRHwT3FfDh9/UEMCy4FQbjd9LW09EE5oVZ
	 CsrMmFiRY98xqEYa/zOswuuTVUh245F4LNEjQrOrocczs81lLukQo9sEhjuA/uKxmSYo6
	 YBkTTntPUe0I86V2cNA+lsP9JqUoQtwoc5lN6kZQDY8YxtT4MXqBBFSAmbEc8ficP5ehA
	 6UkqIl7A31IbO4z8OFltXDVwRAz4BMJPfhLPfQgT2suuYgdAZsMsQf86yjT2L+Op3oBQO
	 r5d9EipON2QKWXn9su9GbndB4uvMSrqCTQ/CXuqXA6aFpS7yBG5mchESPZMuYhABM8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907073;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=smTxzU76UBRPe3Y9vE3nXhVx0j3f+st0E6ZdJ+n7x7I=;
	b=TYYdfQteGi8+Womup63AJ8Pa4hiR1pVyfjPfTqDlshwFJDUki3SDVUgjgm3EZT0vsXi6
	 /qNMrkI+5c1GQTCGr3tV/PfMBJ7plzO9xZH+tXvG+6j1wFvSmyLw9tAOa2ki0+bIziZ72
	 Re/VdIdYWgE1qiHmACI+DBh8p2dE3+g4J3ZrhyfLfVH7WqJ6zCCemSNfcuuKSbRN7PShR
	 R66uKOK0aXxyLK/7YAzK2tTdu4iUhobIDG3Eme7xBsvXo+w6+reD7nPVAE2Oxhz2x4DjU
	 zPDXz9DI5FgJOVEgJtqHHUKX4VS91xKcQVFEPxYsHMevyUAQlLqrLxcW5AgtgP+yWkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWe3p7J9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C64606A31D;
	Thu, 10 Dec 2026 12:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWe3p7J9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183971F00936;
	Thu, 10 Dec 2026 12:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907073;
	bh=smTxzU76UBRPe3Y9vE3nXhVx0j3f+st0E6ZdJ+n7x7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jWe3p7J9JiB6slqY4YPRrQqfsbcRYfRl9UhHQoRTyqRmQb3kcons2kPrZulbSBLEN
	 M/mfP6zX0ZLey+4eZ0lZgiS7Tp9+j0CHKVFyTmsAvWpWyrhiKlGDkOLPvXE0xU2AGz
	 9ZWpnyUC2o7/h1GKkbz1NyVDYwyXZtsHzcFtr7dD1IJdNl8tmjHbMwZCQ8vNnB15zu
	 c+L80PdQBIuKUCXNDxUZ1CoskCldALWeE8i4hXImafLqC/XBffIK6dHbVle4H2nKZX
	 BLdFjCXhAaWqfxQMiRrYsi/l7FVaKamgLwoxrVaJJJfltn+4qamkPvPNwu3LbPqVrW
	 dPLMDZxqtJukQ==
Date: Thu, 10 Dec 2026 13:50:55 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>, fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev, 
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	Aleksa Sarai <aleksa@amutable.com>, Alexander Mikhalitsyn <alex@amutable.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Andy Lutomirski <luto@amacapital.net>, Arnd Bergmann <arnd@arndb.de>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ben Segall <bsegall@google.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Hildenbrand <david@kernel.org>, 
	David Howells <dhowells@redhat.com>, David Woodhouse <dwmw2@infradead.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Eric Biggers <ebiggers@kernel.org>, Georgia Garcia <georgia.garcia@canonical.com>, 
	Giuseppe Scrivano <giuseppe@scrivano.org>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Hugh Dickins <hughd@google.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>, Jan Kara <jack@suse.cz>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	John Johansen <john.johansen@canonical.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josef Bacik <josef@toxicpanda.com>, Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, KP Singh <kpsingh@kernel.org>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Lennart Poettering <lennart@poettering.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Matt Bobrowski <matt@bobrowski.net>, 
	Mel Gorman <mgorman@suse.de>, Michal Hocko <mhocko@suse.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>, 
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Peter Zijlstra <peterz@infradead.org>, 
	Randy Dunlap <rdunlap@infradead.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Serge Hallyn <sergeh@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Song Liu <song@kernel.org>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Valentin Schneider <vschneid@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
References: <20261208144501.1176622-1-jarkko@kernel.org>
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
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>

On Tue, Dec 08, 2026 at 04:44:30PM +0200, Jarkko Sakkinen wrote:
> This is a pretty good ending for this season. I think, despite the mayhem,
> it was good that I took this to the end up to this point.

Let's recap:

* this is version 12 in three weeks
* 275 patches and ~55k lines of diff
* sent to 65 people and 12 mailing lists
* under five different names
* of the 310 replies in these threads 142 are yours
* 120 of them answering your own mails
* 146 are from bots and 22 are from humans
* you sent 8 fixup diffs as replies to your own patches within two minutes
* the fixups is a ridiculous cycle of adding and removing the same bug
  between bots:
  - PATH_TARGET_MNTNS goes into AppArmor on Nov 29 and comes out again on Dec 5
  - userns_set_idmap() lets the opener's credentials confer authority from v5 until a fixup to v10 rips it out again
  - v10 and v11 set MNT_LOCKED on every propagated root and get flagged for it
  - v12 only locks source_mnt and gets flagged for leaving the copies unlocked
  - fix Sashiko proposes for v12 is your v11 code

This isn't development. This is spam with no understanding of the
problem space or the semantics involved.

Some other highlights:

* "give it to bot and they can mass patch like hell"
* "Try it with an agent harness"
* "I guess reached singularity, and the rest is recursive self-improvement"

And why is this series stealing everyone's time by talking down other
developers on our mailing list. What's the point of this.

  If someone claims that it was done with tears and sweat, it is fine by
  me, and I believe that.
  
  If someone claims that the quality is actually great and it all makes
  sense, I'd think again about tokenmaxxing, start going to gym and do
  something to recover the cognitive abilities on top of that :-)
  
  I'm also poet of Claude alike Haikus, so let's put the previous
  paragraph into nutshell:
  
  	AI is like a car; but for brains.
  
  Br, Jarkko

What is this?

Some quick points:

* attaching a mount is tied to the caller's own mount namespace or to an
  anonymous one. The caller's mount namespace is authoritative, not
  whoever created the detached tree. That is literally documented in
  attach_recursive_mnt().

  Your series just does the completely opposite without even a basic
  shred of a threat or permission model that makes sense.

  MOVE_MOUNT_T_MNTNS lets a third party attach into somebody else's live
  mount namespace without may_mount() there and MOVE_MOUNT_CLONE copies
  out of the caller's mount namespace without may_mount() there.

  Cross-userns locking only happens on copy and on propagation. Making
  this safe needs a new notion of who owns a tree in:

  * attach_recursive_mnt()
  * in propagation
  * mount_too_revealing().

  at the very least.

* MNT_LOCKED can't express a lock placed by an outsider because umount
  propagation is symmetric among peers. In v12 the tenant creates a
  peer with unshare(CLONE_NEWNS), unmounts its copy there and the
  "locked" mount is gone, while the injector can't unmount its own
  mount at all. Lock every copy like v10 and v11 did and nobody can
  ever unmount any of them.

* The runfd isn't a boundary. The run's user namespace is owned by the
  caller's euid and every operation re-checks ns_capable() against it.
  The fd conveys nothing.

  The state machine gates RUNFD_SHARE_NSFD and CLONE_INTO_RUNFD and
  that's it. Which is pretty useless. move_mount(), NS_SET_IDMAP and
  FSCONFIG_SET_RUNFD all don't care about it. every namespace in a "run"
  stays reachable through /proc/<pid>/ns, nsfs and setns() in every
  state.

* NS_SET_IDMAP only checks the caller and FSCONFIG_SET_RUNFD overwrites
  fc->cred with the binder's credentials. Both drop the opener
  credential rule that map_write() and fs_context use precisely to stop
  passed fds from turning into confused deputies. So glaring security
  bug there.

* "No embryonic task state" isn't true. CLONE_INTO_RUNFD copies the
  manager's mm and fd table into the run and runs manager code there
  until execve(). There's new special sauce cases in copy_creds(),
  copy_fs(), copy_namespaces() and copy_process(). Yuck.

Most of the fluff this provides is already there or doesn't even need a
new uAPI:

- empty mount namespace: CLONE_EMPTY_MNTNS
- build a mount namespace from the outside: detached mounts plus
  open_tree(OPEN_TREE_NAMESPACE) or fsmount(FSMOUNT_NAMESPACE)
- procfs for another pid namespace: pidns=
- enter a set of namespaces: setns() with a pidfd or nsfs fds
- spawn into and kill a group: CLONE_INTO_CGROUP and cgroup.kill
- init's exit status: PIDFD_INFO_EXIT

I'm annoyed tbh because this is borderline unacceptable spamming with
stuff that isn't even remotely thought out. This is only even remotely
acceptable because David did put in some thought when he sent this years
ago where we already said no.

This doesn't address any of the shortcomings that David's version had.
And it has very very limited intuition why the current semantics need
reworking. It doesn't actually increase security. It just adds api
surface. So not acceptable in this form.

And stop brain-storming solutions on-list.
