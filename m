Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072515;
	b=Ucxo904BPV/a0N2nsu80JWizji2UP9WTKx5wKNtyMi+YpePUykSjNxvqXw+Ym6DBqVq0
	 RQqiWzvk4W8d12MW+uKIXdCNLKgL1rNsTOkLB8uq4s2vbpsy1rfLRv5syVFyUVc+RVB3z
	 OYEfLFF7kR1VjmqxBwacYA1RRlJPxe2ic2/UimfqZEbkNxTvMQJAxqaoD6WjM7A2+qO/4
	 7MeSwhzuhRs5l6HnhzPDhP38rapTIZFEP0mrTj1IGHg635yfrWjImo6rAEodNMm/7RdX8
	 q6L30DO8RjimqPcLtD3BB/hLqW/0kzFJ/UuMhtb1FsdHmjibZUDZ3N+gDYSjEMb1siQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072515;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lnNYDxDuKYA8RWOTtolZp4n/9/SRFKXwQgHV4ZjZZ54=;
	b=DpWJfAUvWzx5yn5HUKsKLW25qH0/b+6uBrNhwc6vUdBy0nbKeVRm8jOG1EBKQ2ByTSws
	 9Felj7QXePAxhmtatqJJfB6rhVUEY6neKlbJrgFhyxlMzi9TSEtIqQvjnYHbZxDDVMwwY
	 EE43h00ArjBqQN9bzVxBRieW/lCT3+b74vryT7UuY7gt42cJHusbKXQ7dDcW1uMcsS9Hq
	 boONTYFn+Azmbd6ythkoGc4IdpZoUt/pJjIIOLS7kFDn61vqL3ip1yd1qSbyh72Zr6yQj
	 arOCzDcUUo1gQUnCxoubexm7P+pQPtq07btffi8HwekNh+/UP1wQo4KwCFb67Ti9oUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP+J3bEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 97970606A31A;
	Sat, 12 Dec 2026 10:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP+J3bEn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3F17D1F01562;
	Sat, 12 Dec 2026 10:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072515;
	bh=lnNYDxDuKYA8RWOTtolZp4n/9/SRFKXwQgHV4ZjZZ54=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DP+J3bEnigCwja/vi0LJJuapbJcv/9bzno2cDtMGFMkNwJsEEFqCwfyxgWY0q5HDZ
	 yxLcAY/8+FW5W1saVYkfviZkH6Akohfyvj8pxq+gWXXgFler0mRfWHu/yvFt8kBv9Y
	 UTV0RYn3q0rn47PpRu+izhYqYwzOHFefvQQsvesCCcYpN4VRSLUu3oUXG+Hx+lfopm
	 INVKzazlu2TUufrCqIfkQAJeG4UKl1iEB1OJpImRhL1XSq31ifLNiioC+lqjm2QDJ+
	 iKZ62UrLCFY9KBxbl4/FE1S9uQR+Y0WMEUn0NPOB4mR+SehQJbxUIW39JBMQMa6MXp
	 nwkTq993NXrUw==
Date: Sat, 12 Dec 2026 12:45:28 +0200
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
Subject: Re: [RFC PATCH v12 28/30] selftests/runfd: A model-based kselftest
Message-ID: <ax0lyGNDYdKzEm7R@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-29-jarkko@kernel.org>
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
In-Reply-To: <20261208144501.1176622-29-jarkko@kernel.org>

On Tue, Dec 08, 2026 at 04:44:58PM +0200, Jarkko Sakkinen wrote:
> The selftest is a seeded test executing artificial container runs. The test
> makes indeterministic choices on each step taken, and executes total 32
> runs.
> 
> The ideal is to keep this in par with runfd.rst, which is done with best
> effort i.e., improved over time.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

I fixed the issues that Christian reported with best effort, and while
at it did some thinking about validation, which led into realization why
this kselftest is not a great, and decision to discard it.

I had to explore the existential claim of progress, because if there is
no progress, there are no any good reasons to continue.

I proceeded that by reading all the associated LKML threads starting
from 2017, and collected an errata of issues [1]. I also updated
runfd.rst [2] reflecting it to the errata, and created a validation
test:

	selftests/runfd: Implement runfd validation test

	Implement a validation test with errata derived from LKML discussions
	2017-2026:

	    ./validate           Run the full suite.
	    ./validate -l        List ID, RUNFD and TITLE in discussion order.
	    ./validate -t 0x03   Run a given errata test.

	Print the URL only when the case fails. Tests have a runfd-column for
	differentiating non-runfd tests, which demonstrate interleaving
	functionality with runfd.

	Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Example how errors are printed when the URL is available (the failure
was synthetized):

	TAP version 13
	1..1
	# Starting 1 tests from 1 test cases.
	#  RUN           launch.0x01 ...
	# /proc/45/uid_map
	# validate.c:579:0x01:Expected status (-2) >= 0 (0)
	# validate.c:579:0x01:launch: No such file or directory
	# validate.c:571:0x01:pthread_join: Success
	# 0x01: Test terminated by assertion
	#          FAIL  launch.0x01
	# 0x01: https://lore.kernel.org/r/20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner/
	not ok 1 0x01 Helper: PID 1 sees root IDs, tmpfs and procfs
	# FAILED: 0 / 1 tests passed.
	# Totals: pass:0 fail:1 xfail:0 xpass:0 skip:0 error:0
	Exit status: 1

Here's the list of 71 errata tests included:

	# /validate64 -l
	ID     RUNFD   TITLE
	0x1e   YES     AUTOKILL kills PID 1 on last close
	0x1f   YES     Closing a duplicate does not trigger AUTOKILL
	0x20   YES     PID 1 survives last close without AUTOKILL
	0x36   YES     The tmpfs root has UID and GID zero
	0x37   YES     The ramfs root has UID and GID zero
	0x07   YES     A relative mount needs a root
	0x08   YES     A second root returns EBUSY
	0x3b   YES     PID 1 shares the manager's network namespace
	0x3e   YES     Concurrent launches create exactly one PID 1
	0x11   YES     A dead run reports status and rejects joins
	0x09   YES     Absolute targets other than / return EINVAL
	0x0a   YES     Each PID 1 sees only its own root
	0x0b   YES     A foreign mount clone retains source restrictions
	0x0c   YES     A clone of a shared mount becomes its slave
	0x0d   YES     A namespace fd keeps the staged mount alive
	0x0e   YES     No PID namespace fd or status before launch
	0x0f   YES     A live run has a PID namespace but no status
	0x10   YES     A second clone joins the PID namespace
	0x12   YES     An invalid GID extent leaves both maps unset
	0x13   YES     A second UID map cannot replace the first
	0x14   YES     UID and GID maps can be installed separately
	0x15   YES     Default GID mapping denies setgroups()
	0x16   YES     Unprivileged creation requires binding
	0x17   YES     Rebinding preserves the original run
	0x18   YES     Binding can retry after a wrong fd type
	0x19   YES     Parsing an option prevents late binding
	0x1a   YES     PID 1 starts in a private UTS namespace
	0x1b   YES     PID 1 shares the manager's UTS namespace
	0x1c   YES     Sharing mount, user or PID namespaces fails
	0x1d   YES     Sharing UTS after launch returns EBUSY
	0x21   YES     A namespace fd does not defer AUTOKILL
	0x22   YES     Unknown runfd flags return EINVAL
	0x23   YES     Runfd and namespace fds are close-on-exec
	0x24   YES     Namespace type zero returns EINVAL
	0x25   YES     An unknown runfd ioctl returns ENOTTY
	0x26   YES     Launch can retry after staging a missing root
	0x27   YES     Incompatible clone flags return EINVAL
	0x28   YES     Clone rejects wrong and closed fds
	0x29   YES     Clone requires the runfd field
	0x2a   YES     Signal zero returns ESRCH before launch
	0x2b   YES     Signal zero succeeds while PID 1 runs
	0x2c   YES     SIGUSR1 reaches PID 1 and a joiner
	0x2d   YES     Signal zero returns ESRCH after exit
	0x2e   YES     Repeated reads return the same exit status
	0x2f   YES     Exit status survives waitpid()
	0x30   YES     SIGKILL status matches waitpid()
	0x31   YES     POLLHUP persists after waitpid()
	0x32   YES     listmount() counts a mount added after launch
	0x33   YES     PID 1 sees a mount added after launch
	0x34   YES     A joiner sees a mount added after launch
	0x35   YES     A live mount stays private to its run
	0x38   YES     The devpts ptmx node has UID and GID zero
	0x39   YES     Mqueue uses the run's IPC namespace
	0x3a   YES     PID 1 shares the manager's IPC namespace
	0x3c   YES     PID 1 shares the manager's cgroup namespace
	0x3d   YES     PID 1 shares the manager's time namespace
	0x3f   YES     Concurrent joiners get distinct PIDs
	0x40   YES     Concurrent failed launches allow retry
	0x01   NO      Helper: PID 1 sees root IDs, tmpfs and procfs
	0x02   NO      Helper: launch preserves manager state
	0x03   NO      Helper: manager receives PID 1 exit status
	0x04   YES     Runfd: PID 1 sees root IDs, tmpfs and procfs
	0x05   YES     Runfd: launch preserves manager state
	0x06   YES     Runfd: PID 1 exit status matches waitpid()
	0x41   YES     A recursive clone needs source mount authority
	0x42   YES     A shared destination rejects both kinds of import
	0x43   YES     An imported tree can be detached only as a unit
	0x44   YES     A detached import cannot retain foreign peers
	0x45   YES     ID mapping checks both caller and opener
	0x46   YES     Binding requires the credentials saved by fsopen()
	0x47   YES     A detached import rechecks source mount authority

Run-transcripts for UID 0 and UID 1000 can be found at the end of this
message.

I don't know yet if it makes sense to continue but this provides for me
enough smoking gun evidence that both effort and progress was done. And
to add, by having this validation test based, I can rebase runfd-branch
without functionality breaking, and keep it up to date at 2027 and 
forward.

Progress is made when the last index in the errata increases.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/tree/tools/testing/selftests/runfd/errata.c?h=runfd
[2] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/tree/Documentation/userspace-api/runfd.rst?h=runfd

Br, Jarkko

UID 0
=====

TAP version 13
1..71
# Starting 71 tests from 6 test cases.
#  RUN           launch.0x01 ...
#            OK  launch.0x01
ok 1 0x01 Helper: PID 1 sees root IDs, tmpfs and procfs
#  RUN           launch.0x02 ...
#            OK  launch.0x02
ok 2 0x02 Helper: launch preserves manager state
#  RUN           launch.0x03 ...
#            OK  launch.0x03
ok 3 0x03 Helper: manager receives PID 1 exit status
#  RUN           launch.0x04 ...
#            OK  launch.0x04
ok 4 0x04 Runfd: PID 1 sees root IDs, tmpfs and procfs
#  RUN           launch.0x05 ...
#            OK  launch.0x05
ok 5 0x05 Runfd: launch preserves manager state
#  RUN           launch.0x06 ...
#            OK  launch.0x06
ok 6 0x06 Runfd: PID 1 exit status matches waitpid()
#  RUN           mounts.0x07 ...
#            OK  mounts.0x07
ok 7 0x07 A relative mount needs a root
#  RUN           mounts.0x08 ...
#            OK  mounts.0x08
ok 8 0x08 A second root returns EBUSY
#  RUN           mounts.0x09 ...
#            OK  mounts.0x09
ok 9 0x09 Absolute targets other than / return EINVAL
#  RUN           mounts.0x0a ...
#            OK  mounts.0x0a
ok 10 0x0a Each PID 1 sees only its own root
#  RUN           mounts.0x16 ...
#            OK  mounts.0x16
ok 11 0x16 Unprivileged creation requires binding
#  RUN           mounts.0x17 ...
#            OK  mounts.0x17
ok 12 0x17 Rebinding preserves the original run
#  RUN           mounts.0x18 ...
#            OK  mounts.0x18
ok 13 0x18 Binding can retry after a wrong fd type
#  RUN           mounts.0x22 ...
#            OK  mounts.0x22
ok 14 0x22 Unknown runfd flags return EINVAL
#  RUN           mounts.0x23 ...
#            OK  mounts.0x23
ok 15 0x23 Runfd and namespace fds are close-on-exec
#  RUN           mounts.0x24 ...
#            OK  mounts.0x24
ok 16 0x24 Namespace type zero returns EINVAL
#  RUN           mounts.0x25 ...
#            OK  mounts.0x25
ok 17 0x25 An unknown runfd ioctl returns ENOTTY
#  RUN           mounts.0x26 ...
#            OK  mounts.0x26
ok 18 0x26 Launch can retry after staging a missing root
#  RUN           mounts.0x36 ...
#            OK  mounts.0x36
ok 19 0x36 The tmpfs root has UID and GID zero
#  RUN           mounts.0x37 ...
#            OK  mounts.0x37
ok 20 0x37 The ramfs root has UID and GID zero
#  RUN           mounts.0x38 ...
#            OK  mounts.0x38
ok 21 0x38 The devpts ptmx node has UID and GID zero
#  RUN           mounts.0x39 ...
#            OK  mounts.0x39
ok 22 0x39 Mqueue uses the run's IPC namespace
#  RUN           mounts.0x40 ...
#            OK  mounts.0x40
ok 23 0x40 Concurrent failed launches allow retry
#  RUN           mounts.0x41 ...
#            OK  mounts.0x41
ok 24 0x41 A recursive clone needs source mount authority
#  RUN           mounts.0x46 ...
#            OK  mounts.0x46
ok 25 0x46 Binding requires the credentials saved by fsopen()
#  RUN           foreign.0x0b ...
#            OK  foreign.0x0b
ok 26 0x0b A foreign mount clone retains source restrictions
#  RUN           foreign.0x0c ...
#            OK  foreign.0x0c
ok 27 0x0c A clone of a shared mount becomes its slave
#  RUN           foreign.0x0d ...
#            OK  foreign.0x0d
ok 28 0x0d A namespace fd keeps the staged mount alive
#  RUN           foreign.0x19 ...
#            OK  foreign.0x19
ok 29 0x19 Parsing an option prevents late binding
#  RUN           foreign.0x42 ...
#            OK  foreign.0x42
ok 30 0x42 A shared destination rejects both kinds of import
#  RUN           foreign.0x43 ...
#            OK  foreign.0x43
ok 31 0x43 An imported tree can be detached only as a unit
#  RUN           foreign.0x44 ...
#            OK  foreign.0x44
ok 32 0x44 A detached import cannot retain foreign peers
#  RUN           foreign.0x47 ...
#            OK  foreign.0x47
ok 33 0x47 A detached import rechecks source mount authority
#  RUN           lifecycle.0x0e ...
#            OK  lifecycle.0x0e
ok 34 0x0e No PID namespace fd or status before launch
#  RUN           lifecycle.0x0f ...
#            OK  lifecycle.0x0f
ok 35 0x0f A live run has a PID namespace but no status
#  RUN           lifecycle.0x10 ...
#            OK  lifecycle.0x10
ok 36 0x10 A second clone joins the PID namespace
#  RUN           lifecycle.0x11 ...
#            OK  lifecycle.0x11
ok 37 0x11 A dead run reports status and rejects joins
#  RUN           lifecycle.0x1a ...
#            OK  lifecycle.0x1a
ok 38 0x1a PID 1 starts in a private UTS namespace
#  RUN           lifecycle.0x1b ...
#            OK  lifecycle.0x1b
ok 39 0x1b PID 1 shares the manager's UTS namespace
#  RUN           lifecycle.0x1c ...
#            OK  lifecycle.0x1c
ok 40 0x1c Sharing mount, user or PID namespaces fails
#  RUN           lifecycle.0x1d ...
#            OK  lifecycle.0x1d
ok 41 0x1d Sharing UTS after launch returns EBUSY
#  RUN           lifecycle.0x1e ...
#            OK  lifecycle.0x1e
ok 42 0x1e AUTOKILL kills PID 1 on last close
#  RUN           lifecycle.0x1f ...
#            OK  lifecycle.0x1f
ok 43 0x1f Closing a duplicate does not trigger AUTOKILL
#  RUN           lifecycle.0x21 ...
#            OK  lifecycle.0x21
ok 44 0x21 A namespace fd does not defer AUTOKILL
#  RUN           lifecycle.0x27 ...
#            OK  lifecycle.0x27
ok 45 0x27 Incompatible clone flags return EINVAL
#  RUN           lifecycle.0x28 ...
#            OK  lifecycle.0x28
ok 46 0x28 Clone rejects wrong and closed fds
#  RUN           lifecycle.0x29 ...
#            OK  lifecycle.0x29
ok 47 0x29 Clone requires the runfd field
#  RUN           lifecycle.0x2a ...
#            OK  lifecycle.0x2a
ok 48 0x2a Signal zero returns ESRCH before launch
#  RUN           lifecycle.0x2b ...
#            OK  lifecycle.0x2b
ok 49 0x2b Signal zero succeeds while PID 1 runs
#  RUN           lifecycle.0x2c ...
#            OK  lifecycle.0x2c
ok 50 0x2c SIGUSR1 reaches PID 1 and a joiner
#  RUN           lifecycle.0x2d ...
#            OK  lifecycle.0x2d
ok 51 0x2d Signal zero returns ESRCH after exit
#  RUN           lifecycle.0x2e ...
#            OK  lifecycle.0x2e
ok 52 0x2e Repeated reads return the same exit status
#  RUN           lifecycle.0x2f ...
#            OK  lifecycle.0x2f
ok 53 0x2f Exit status survives waitpid()
#  RUN           lifecycle.0x30 ...
#            OK  lifecycle.0x30
ok 54 0x30 SIGKILL status matches waitpid()
#  RUN           lifecycle.0x31 ...
#            OK  lifecycle.0x31
ok 55 0x31 POLLHUP persists after waitpid()
#  RUN           lifecycle.0x32 ...
#            OK  lifecycle.0x32
ok 56 0x32 listmount() counts a mount added after launch
#  RUN           lifecycle.0x33 ...
#            OK  lifecycle.0x33
ok 57 0x33 PID 1 sees a mount added after launch
#  RUN           lifecycle.0x34 ...
#            OK  lifecycle.0x34
ok 58 0x34 A joiner sees a mount added after launch
#  RUN           lifecycle.0x35 ...
#            OK  lifecycle.0x35
ok 59 0x35 A live mount stays private to its run
#  RUN           lifecycle.0x3a ...
#            OK  lifecycle.0x3a
ok 60 0x3a PID 1 shares the manager's IPC namespace
#  RUN           lifecycle.0x3b ...
#            OK  lifecycle.0x3b
ok 61 0x3b PID 1 shares the manager's network namespace
#  RUN           lifecycle.0x3c ...
#            OK  lifecycle.0x3c
ok 62 0x3c PID 1 shares the manager's cgroup namespace
#  RUN           lifecycle.0x3d ...
#            OK  lifecycle.0x3d
ok 63 0x3d PID 1 shares the manager's time namespace
#  RUN           lifecycle.0x3e ...
#            OK  lifecycle.0x3e
ok 64 0x3e Concurrent launches create exactly one PID 1
#  RUN           lifecycle.0x3f ...
#            OK  lifecycle.0x3f
ok 65 0x3f Concurrent joiners get distinct PIDs
#  RUN           idmap.0x12 ...
#            OK  idmap.0x12
ok 66 0x12 An invalid GID extent leaves both maps unset
#  RUN           idmap.0x13 ...
#            OK  idmap.0x13
ok 67 0x13 A second UID map cannot replace the first
#  RUN           idmap.0x14 ...
#            OK  idmap.0x14
ok 68 0x14 UID and GID maps can be installed separately
#  RUN           idmap.0x15 ...
#            OK  idmap.0x15
ok 69 0x15 Default GID mapping denies setgroups()
#  RUN           idmap.0x45 ...
#            OK  idmap.0x45
ok 70 0x45 ID mapping checks both caller and opener
#  RUN           lifetime.0x20 ...
#            OK  lifetime.0x20
ok 71 0x20 PID 1 survives last close without AUTOKILL
# PASSED: 71 / 71 tests passed.
# Totals: pass:71 fail:0 xfail:0 xpass:0 skip:0 error:0
Exit status: 0

UID 1000
========

TAP version 13
1..71
# Starting 71 tests from 6 test cases.
#  RUN           launch.0x01 ...
#            OK  launch.0x01
ok 1 0x01 Helper: PID 1 sees root IDs, tmpfs and procfs
#  RUN           launch.0x02 ...
#            OK  launch.0x02
ok 2 0x02 Helper: launch preserves manager state
#  RUN           launch.0x03 ...
#            OK  launch.0x03
ok 3 0x03 Helper: manager receives PID 1 exit status
#  RUN           launch.0x04 ...
#            OK  launch.0x04
ok 4 0x04 Runfd: PID 1 sees root IDs, tmpfs and procfs
#  RUN           launch.0x05 ...
#            OK  launch.0x05
ok 5 0x05 Runfd: launch preserves manager state
#  RUN           launch.0x06 ...
#            OK  launch.0x06
ok 6 0x06 Runfd: PID 1 exit status matches waitpid()
#  RUN           mounts.0x07 ...
#            OK  mounts.0x07
ok 7 0x07 A relative mount needs a root
#  RUN           mounts.0x08 ...
#            OK  mounts.0x08
ok 8 0x08 A second root returns EBUSY
#  RUN           mounts.0x09 ...
#            OK  mounts.0x09
ok 9 0x09 Absolute targets other than / return EINVAL
#  RUN           mounts.0x0a ...
#            OK  mounts.0x0a
ok 10 0x0a Each PID 1 sees only its own root
#  RUN           mounts.0x16 ...
#            OK  mounts.0x16
ok 11 0x16 Unprivileged creation requires binding
#  RUN           mounts.0x17 ...
#            OK  mounts.0x17
ok 12 0x17 Rebinding preserves the original run
#  RUN           mounts.0x18 ...
#            OK  mounts.0x18
ok 13 0x18 Binding can retry after a wrong fd type
#  RUN           mounts.0x22 ...
#            OK  mounts.0x22
ok 14 0x22 Unknown runfd flags return EINVAL
#  RUN           mounts.0x23 ...
#            OK  mounts.0x23
ok 15 0x23 Runfd and namespace fds are close-on-exec
#  RUN           mounts.0x24 ...
#            OK  mounts.0x24
ok 16 0x24 Namespace type zero returns EINVAL
#  RUN           mounts.0x25 ...
#            OK  mounts.0x25
ok 17 0x25 An unknown runfd ioctl returns ENOTTY
#  RUN           mounts.0x26 ...
#            OK  mounts.0x26
ok 18 0x26 Launch can retry after staging a missing root
#  RUN           mounts.0x36 ...
#            OK  mounts.0x36
ok 19 0x36 The tmpfs root has UID and GID zero
#  RUN           mounts.0x37 ...
#            OK  mounts.0x37
ok 20 0x37 The ramfs root has UID and GID zero
#  RUN           mounts.0x38 ...
#            OK  mounts.0x38
ok 21 0x38 The devpts ptmx node has UID and GID zero
#  RUN           mounts.0x39 ...
#            OK  mounts.0x39
ok 22 0x39 Mqueue uses the run's IPC namespace
#  RUN           mounts.0x40 ...
#            OK  mounts.0x40
ok 23 0x40 Concurrent failed launches allow retry
#  RUN           mounts.0x41 ...
#            OK  mounts.0x41
ok 24 0x41 A recursive clone needs source mount authority
#  RUN           mounts.0x46 ...
#            OK  mounts.0x46
ok 25 0x46 Binding requires the credentials saved by fsopen()
#  RUN           foreign.0x0b ...
#            OK  foreign.0x0b
ok 26 0x0b A foreign mount clone retains source restrictions
#  RUN           foreign.0x0c ...
#            OK  foreign.0x0c
ok 27 0x0c A clone of a shared mount becomes its slave
#  RUN           foreign.0x0d ...
#            OK  foreign.0x0d
ok 28 0x0d A namespace fd keeps the staged mount alive
#  RUN           foreign.0x19 ...
#            OK  foreign.0x19
ok 29 0x19 Parsing an option prevents late binding
#  RUN           foreign.0x42 ...
#            OK  foreign.0x42
ok 30 0x42 A shared destination rejects both kinds of import
#  RUN           foreign.0x43 ...
#            OK  foreign.0x43
ok 31 0x43 An imported tree can be detached only as a unit
#  RUN           foreign.0x44 ...
#            OK  foreign.0x44
ok 32 0x44 A detached import cannot retain foreign peers
#  RUN           foreign.0x47 ...
#            OK  foreign.0x47
ok 33 0x47 A detached import rechecks source mount authority
#  RUN           lifecycle.0x0e ...
#            OK  lifecycle.0x0e
ok 34 0x0e No PID namespace fd or status before launch
#  RUN           lifecycle.0x0f ...
#            OK  lifecycle.0x0f
ok 35 0x0f A live run has a PID namespace but no status
#  RUN           lifecycle.0x10 ...
#            OK  lifecycle.0x10
ok 36 0x10 A second clone joins the PID namespace
#  RUN           lifecycle.0x11 ...
#            OK  lifecycle.0x11
ok 37 0x11 A dead run reports status and rejects joins
#  RUN           lifecycle.0x1a ...
#            OK  lifecycle.0x1a
ok 38 0x1a PID 1 starts in a private UTS namespace
#  RUN           lifecycle.0x1b ...
#            OK  lifecycle.0x1b
ok 39 0x1b PID 1 shares the manager's UTS namespace
#  RUN           lifecycle.0x1c ...
#            OK  lifecycle.0x1c
ok 40 0x1c Sharing mount, user or PID namespaces fails
#  RUN           lifecycle.0x1d ...
#            OK  lifecycle.0x1d
ok 41 0x1d Sharing UTS after launch returns EBUSY
#  RUN           lifecycle.0x1e ...
#            OK  lifecycle.0x1e
ok 42 0x1e AUTOKILL kills PID 1 on last close
#  RUN           lifecycle.0x1f ...
#            OK  lifecycle.0x1f
ok 43 0x1f Closing a duplicate does not trigger AUTOKILL
#  RUN           lifecycle.0x21 ...
#            OK  lifecycle.0x21
ok 44 0x21 A namespace fd does not defer AUTOKILL
#  RUN           lifecycle.0x27 ...
#            OK  lifecycle.0x27
ok 45 0x27 Incompatible clone flags return EINVAL
#  RUN           lifecycle.0x28 ...
#            OK  lifecycle.0x28
ok 46 0x28 Clone rejects wrong and closed fds
#  RUN           lifecycle.0x29 ...
#            OK  lifecycle.0x29
ok 47 0x29 Clone requires the runfd field
#  RUN           lifecycle.0x2a ...
#            OK  lifecycle.0x2a
ok 48 0x2a Signal zero returns ESRCH before launch
#  RUN           lifecycle.0x2b ...
#            OK  lifecycle.0x2b
ok 49 0x2b Signal zero succeeds while PID 1 runs
#  RUN           lifecycle.0x2c ...
#            OK  lifecycle.0x2c
ok 50 0x2c SIGUSR1 reaches PID 1 and a joiner
#  RUN           lifecycle.0x2d ...
#            OK  lifecycle.0x2d
ok 51 0x2d Signal zero returns ESRCH after exit
#  RUN           lifecycle.0x2e ...
#            OK  lifecycle.0x2e
ok 52 0x2e Repeated reads return the same exit status
#  RUN           lifecycle.0x2f ...
#            OK  lifecycle.0x2f
ok 53 0x2f Exit status survives waitpid()
#  RUN           lifecycle.0x30 ...
#            OK  lifecycle.0x30
ok 54 0x30 SIGKILL status matches waitpid()
#  RUN           lifecycle.0x31 ...
#            OK  lifecycle.0x31
ok 55 0x31 POLLHUP persists after waitpid()
#  RUN           lifecycle.0x32 ...
#            OK  lifecycle.0x32
ok 56 0x32 listmount() counts a mount added after launch
#  RUN           lifecycle.0x33 ...
#            OK  lifecycle.0x33
ok 57 0x33 PID 1 sees a mount added after launch
#  RUN           lifecycle.0x34 ...
#            OK  lifecycle.0x34
ok 58 0x34 A joiner sees a mount added after launch
#  RUN           lifecycle.0x35 ...
#            OK  lifecycle.0x35
ok 59 0x35 A live mount stays private to its run
#  RUN           lifecycle.0x3a ...
#            OK  lifecycle.0x3a
ok 60 0x3a PID 1 shares the manager's IPC namespace
#  RUN           lifecycle.0x3b ...
#            OK  lifecycle.0x3b
ok 61 0x3b PID 1 shares the manager's network namespace
#  RUN           lifecycle.0x3c ...
#            OK  lifecycle.0x3c
ok 62 0x3c PID 1 shares the manager's cgroup namespace
#  RUN           lifecycle.0x3d ...
#            OK  lifecycle.0x3d
ok 63 0x3d PID 1 shares the manager's time namespace
#  RUN           lifecycle.0x3e ...
#            OK  lifecycle.0x3e
ok 64 0x3e Concurrent launches create exactly one PID 1
#  RUN           lifecycle.0x3f ...
#            OK  lifecycle.0x3f
ok 65 0x3f Concurrent joiners get distinct PIDs
#  RUN           idmap.0x12 ...
#            OK  idmap.0x12
ok 66 0x12 An invalid GID extent leaves both maps unset
#  RUN           idmap.0x13 ...
#            OK  idmap.0x13
ok 67 0x13 A second UID map cannot replace the first
#  RUN           idmap.0x14 ...
#            OK  idmap.0x14
ok 68 0x14 UID and GID maps can be installed separately
#  RUN           idmap.0x15 ...
#            OK  idmap.0x15
ok 69 0x15 Default GID mapping denies setgroups()
#  RUN           idmap.0x45 ...
#            OK  idmap.0x45
ok 70 0x45 ID mapping checks both caller and opener
#  RUN           lifetime.0x20 ...
#            OK  lifetime.0x20
ok 71 0x20 PID 1 survives last close without AUTOKILL
# PASSED: 71 / 71 tests passed.
# Totals: pass:71 fail:0 xfail:0 xpass:0 skip:0 error:0
Exit status: 0
