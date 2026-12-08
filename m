Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741111;
	b=mAGj0c65eqJQrfDSg/dQfuSXjPhkrM5Ic9HoDgShfVIBBphgd9Cpk32AIvJfuKdmnxHN
	 gNm+Bbm6+VmUCbEN5AK4xHlwLqMbkHFiwA3o2+VMygPeZVpZTKW5HN70aCq2H4sDOh1CA
	 XMRY7dIYdXPTHtNLaix6aYQWOL/354fjQ40DABAWLYPGXBYr93Lw9tubpl5SQiWYNrk0f
	 YegUaerxv+bQHdqIor7bI15jM/758EmYILpAbBUAbz2nQAJC3CdxDQqgEy7OySlTLZFYR
	 H4XCWsWfBFqYWHGgLqi0BR/FBRqoP1LGJEbLk9t2Kpl4tHh+JlnUsRYxFoTe0IKLlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ty0JVkJSJt49vpOXKArEeTsvGx2nsNf91LYCkcEUPGU=;
	b=G4p+Yo5Cicu+lZmrS+KBXb+8DtfKTtM/901nte6b7iRB0CAuMAvS/hFfN6RJo+B1I2JU
	 lmDJlA5wjXd2b0+bkkEqMtBX/vF4pgb7cEPfODmmxcp8z0uDG5SvHVmOzTfdPY4D8Cvzn
	 4bbC3YCvw/+lMZa4/R0z2dU52dGQpYeNeDmiph4uR23kbSV2G3BjIQIvp8HBo4mv0E5kA
	 sIlYLp/NcZ1WhGGK8dDU+2zgoeYWS6XvaILWz4NFAg3pYBszCcAbzN5CQpotFtm07alxb
	 iOggCvP9gZFb11vbajNyzEn5Kw/cGray32sQWtphOlIPsfwc8Y43lxsijBEG6x/m7Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0aCctkd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BEACE606A333;
	Tue,  8 Dec 2026 14:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0aCctkd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 90FA21F0092B;
	Tue,  8 Dec 2026 14:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741111;
	bh=Ty0JVkJSJt49vpOXKArEeTsvGx2nsNf91LYCkcEUPGU=;
	h=From:To:Cc:Subject:Date;
	b=D0aCctkdfgHcPjlrSp1ePj/rp+lU6NerBb3pIAkfB1QfLNyHZCbhdE6tfSs65V/67
	 UBlECM5pnTCjtjyH5qLTzG7b59gOmLi67wXopKBW1IpVT2U+M1fCj8EkxbsdvbdnVS
	 bc8a7RkNDo81S/NmH8bQLGWum5oUTx2047akYjxOLsWOIXltEuTSAdapfSlL0b7CGI
	 XYpojaoLg6ojpzRWUi54GaCyVN9dWqBxSQg78bfdHhRfcx6jKDIskNvLRIFhWl0YK7
	 sRfu5M8LQ8mrsJ8+wrWM/6j0/7k459SNR6cflia/5ugmYtS1RqmWR1M3x2/MkyjmR2
	 KO1pi6a5wfKPw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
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
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Date: Tue,  8 Dec 2026 16:44:30 +0200
Message-ID: <20261208144501.1176622-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an outcome of my own analysis, which I'm quite happy about after
all this, as I could understand the role of Cells finaly, and harmonize
the architecture accordingly. My personal take is that the sum is better
than its parts.

This is a pretty good ending for this season. I think, despite the mayhem,
it was good that I took this to the end up to this point. I would never
have been able to understand Cells as well as I do now, and get is
value, if I had not gone through the rabbit hole. I'll just leave it
there.

Hope this provides some insight, regardless of standing point on this
matter. The definition of Cells can be freely corrected as I just wrote
down my informal understanding of it.

Thank you.

RUNS
====

A run is essentially an in-flight controller for a task executing PID 1,
or the init process. Combined with the inverted share semantics for the
namespace it resembles a container but is actually an execution context
for a container alike entity.

runfd() creates the run and returns its control file descriptor before
any process starts.

A run goes through the following states:

  RUNFD_NEW       No task has entered. The namespaces are fresh and the
                  mount namespace is empty.
  RUNFD_STARTING  The first clone3(CLONE_INTO_RUNFD) is creating PID 1.
                  If it fails, the run returns to RUNFD_NEW.
  RUNFD_RUNNING   PID 1 has started. Subsequent clone3() calls can join.
  RUNFD_DEAD      PID 1 has exited and PID namespace teardown is complete.
                  poll() reports POLLHUP; RUNFD_GET_EXIT_STATUS returns
                  init's status.

A sequence captured from Chromium with a patched sandbox shows how its
synchronization primitive resembling nature:

    Browser                              Kernel                    Zygote
       |------------- runfd(0) ----------->|
       |<------------ run fd --------------|
       |------ RUNFD_GET_NSFD (user) ----->|
       |---------- NS_SET_IDMAP ---------->|
       |----- RUNFD_GET_NSFD (mount) ----->|
       |----- move_mount() (clone /) ----->|
       |---- clone3(CLONE_INTO_RUNFD) ---->|
       |                                   |------ start PID 1 ----->|
       |<----------- child PID ------------|                         |
       |                                   |<------ execve() --------|

CELLS
=====

Cells creates and configures groups of processes closed from the outside
world. The configuration defines the inter-process constraints between
the inmate processes, which rationalizes and underlines its existential
purpose. In other words, Cells defines the rest state for a container
alike entity.

An app and its sidecar can share one Cell budget [1, 5]. For example, a
manager could store this configuration:

    cell web:
        budget: web.slice
        app:     root=app-root
        sidecar: root=sidecar-root, net=app

The manager opens the budget cgroup on this host. It gives each component
its own root and shares the app's network namespace before either starts.
Here, CELL_ADD_RUNFD sketches how to register each run by name:

    int cellfd = cell_create(-1, 0);
    cell_configure(cellfd, CELL_SET_FD, "budget", NULL, cg_dfd);

    int run_app = runfd(0);
    int run_sidecar = runfd(0);
    int netfd = ioctl(run_app, RUNFD_GET_NSFD, CLONE_NEWNET);
    ioctl(run_sidecar, RUNFD_SHARE_NSFD, netfd);
    close(netfd);

    /* Install the UID/GID mappings and root for each run. */
    cell_configure(cellfd, CELL_ADD_RUNFD, "app", NULL, run_app);
    cell_configure(cellfd, CELL_ADD_RUNFD, "sidecar", NULL, run_sidecar);
    cell_configure(cellfd, CELL_CMD_SEAL, NULL, NULL, 0);

Sealing commits Cell configuration. Each run remains in RUNFD_NEW until
its own first clone3(). Use the run fd to choose the namespace set and
the Cell's cgroup fd to charge both processes to the same budget:

    struct clone_args args = {
        .flags = CLONE_INTO_RUNFD | CLONE_INTO_CGROUP,
        .exit_signal = SIGCHLD,
        .cgroup = cg_dfd,
        .runfd = run_app,
    };
    if (clone3(&args, sizeof(args)) == 0)
        exec_app();

    args.runfd = run_sidecar;
    if (clone3(&args, sizeof(args)) == 0)
        exec_sidecar();

If the app's PID 1 exits, the sidecar can keep running. The Cell manager
gets the app's exit status and decides what to restart. To move web:

    source:      save web's configuration and workload state
    destination: open the local budget cgroup; create fresh runs
                 share app.net with sidecar; start from saved state

EARLIER REVIEW
==============

The earlier review for David's patch set had a couple of important remarks
from Al Viro, which are worth of addressing separately.

Al Viro noted that an empty mount namespace breaks assumptions about never
reaching its absolute root [3]. This series uses mainline's nullfs-rooted
CLONE_EMPTY_MNTNS. The special destination "/" is covered once; later paths
are resolved relative to the live root with LOOKUP_IN_ROOT. That lookup is
not performed under namespace_lock(). The attach path takes the mountpoint
and namespace locks, rechecks that the destination is in the target mount
namespace and rejects aliases of its root.

Viro also asked how cross-namespace mounting fits attach_recursive_mnt()
and its security rules [4]. The operation checks CAP_SYS_ADMIN in the user
namespace owning the target mount namespace, applies mount_too_revealing()
to foreign mounts, checks nsfs loops against the destination, and passes
flags to security_move_mount(). AppArmor treats MOVE_MOUNT_CLONE as a
recursive bind. attach_recursive_mnt() runs under namespace_lock(), takes
mount_lock for the commit, and locks foreign copies there, including
MNT_LOCKED on a foreign root when it has no expiry-list entry. This is
separate from the path lookup and its confinement.

CONCLUSION
==========

Neither a run nor a cell is exactly a container but they can provide in
tandem an entity that walks, talks and acts like a one. The architectural
cuts are surprsingly clean, and being able to build and run a kernel
with both features supplemented provides supportive evidence for this.

This thinking is also supported by previous architecture choices in Linux,
which favor transmutating tasks, or their execution flow, as needed over
introducing completely new task alike entities.

The Chromium test was well worth it in addition to the previous SystemD,
Bubblewrap and Podman integrations, as it at best highlight the basic
use case for runs.

REFERENCES
==========

[1] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com/
[2] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/ucells.git/
[3] https://lore.kernel.org/all/20190217001152.GR2217@ZenIV.linux.org.uk/
[4] https://lore.kernel.org/all/20190217001440.GS2217@ZenIV.linux.org.uk/

CHANGES
=======

v12:
- Replace waitid(P_RUNFD) with RUNFD_GET_EXIT_STATUS. Any holder of the
  run fd can read init's wait status after teardown without reaping it.
- Pair ID-map publication with acquire loads in lockless readers.
- Validate the destination before allocating a recursive mount clone.
- Gate CONFIG_RUNFD on clone3() availability and keep RUNFD_AUTOKILL as
  the only runfd() creation flag.
- Add the seeded lifecycle kselftest and update runfd.rst and its example
  for the exit status ioctl.

v11:
- Rename CLONE_INTO_RUN, FSCONFIG_SET_RUN and FS_RUN_MOUNT to
  CLONE_INTO_RUNFD, FSCONFIG_SET_RUNFD and FS_RUNFD_MOUNT, rename the
  RUNFD_INIT and RUNFD_FORKING states to RUNFD_NEW and RUNFD_STARTING, and
  replace ->set_run() with the fs_context ->set_ns() operation.
- Replace the run sharing, entry and signal LSM hooks with the common
  namespace_use hook and per-recipient task_kill, keep runfd_alloc and
  runfd_clone, drop the unused per-run security blob, convert Landlock to
  namespace_use, and call namespace_free without a security blob.
- Check only the caller's capability in NS_SET_IDMAP and validate all
  requested maps before installing any (bpf-ci).
- Restore mainline procfs gid= handling on mount and remount, take the
  devpts ptmx owner from the mount's user namespace, and explain the mqueue
  reconfigure change in its changelog (bpf-ci).
- Share the PID namespace teardown check in pidns_is_adding(), recheck
  after PID allocation in fork, and walk ancestors only when crossing a PID
  namespace boundary (bpf-ci).
- Simplify the pidfd_send_signal() error tally, take the lock in
  mnt_already_visible(), drop AppArmor PATH_TARGET_MNTNS, add
  mnt_ns_get_root() kernel-doc, stop holding the run fd across
  waitid(P_RUNFD), and drop a stray BPF include (bpf-ci).
- Move non-runfd material out of runfd.rst; document when a run-bound
  mount can be attached, fsconfig phase errors, partial signal delivery
  and the reaping rules, and add a runnable example to the userspace API
  manual.
- Fix changelogs that claimed no functional change or used old ioctl names
  (bpf-ci).

v10:
- Reduced to *SINGLE* new syscall.
- Rename nsexec_open() to runfd() and update the related interface names.
- Replace userns_set_idmap() with the NS_SET_IDMAP ioctl on the user
  namespace descriptor.
- Drop the in-tree nsexec selftests and package the standalone ucells
  runner in the Buildroot runfd image.
- Include the runfd kernel-doc in the userspace API manual and register
  the ioctl range in a separate patch.

v9:
- The main theme is the refactorization of userland_open() into nsexec()
  and rewriting the cover letter to be focused on execution rather than
  data structures, as latter should be only consequence of the former.
- Rewrite the kselftest as a seed-replayable model-based fuzzer.
- Rename userland to nsexec across syscalls, ioctls, clone3(), waitid(),
  fsconfig(), LSM hooks, documentation, selftests, and MAINTAINERS.
- Rename USERLAND_KILL_ON_CLOSE to NSEXEC_AUTOKILL and drop
  USERLAND_CLOEXEC in favor of unconditional O_CLOEXEC on nsexec_open().
- Recheck CAP_SYS_ADMIN on fc->user_ns after ->set_nsexec(), gate
  FSCONFIG_SET_NSEXEC on CONFIG_NSEXEC, preserve proc and mqueue
  namespaces on FS_CONTEXT_FOR_RECONFIGURE, and validate proc gid= against
  fc->user_ns via fsparam_gid().
- NOTE: Despite the patch set size grows, the feature size does not,
  which is about 2400 lines added and 260 removed. This patch set is
  dominated by the Python test suite (for a good reason).

v8:
- Pass MOVE_MOUNT_* flags to security_move_mount(), mediate
  MOVE_MOUNT_CLONE as MS_BIND | MS_REC in AppArmor, and enforce Landlock
  namespace restrictions on userland entry and sharing (Sashiko).
- Move USERLAND_ALL_FLAGS out of uAPI, rename USERLAND_CLOSE_ON_EXEC to
  USERLAND_CLOEXEC, drop unused userland_copy(), userland_exit(), and
  fsconfig_set_userland() code, and reset exec_state->dumpable whenever
  exec_state->user_ns originates outside the target user namespace
  (Sashiko, Askar Safin).
- Fix sys_userns_set_idmap() kernel-doc range syntax and document
  CLONE_INTO_USERLAND pre-execve() ptrace_may_access() isolation
  (Sashiko, Askar Safin).
- Route unshare() and setns() via ctypes for Python 3.9 compatibility,
  isolate /tmp mount propagation when running as root, and derive the
  E2BIG buffer size from SC_PAGE_SIZE in selftests/userland (Sashiko).

v7:
- Move userland_copy() outside tasklist_lock, loop in userland_waitid()
  across bootstrap retries, defer fsmount() may_mount() on
  userland_bound contexts, and clean up mount/idmap helpers (Sashiko).
- Move userland.rst prose into modular kernel-doc comments, document
  ->set_userland() in mount_api.rst, and harden selftests/userland for
  x32/i386, CONFIG_TIME_NS=n, and SOCK_SEQPACKET fd passing (Sashiko).

v6:
- Rename rootns to userland, replace ROOTNS_WAIT and ROOTNS_KILL ioctls
  with waitid(P_USERLAND) and pidfd_send_signal(), and add
  USERLAND_SHARE_NSFD plus security_userland_share().
- Gate FSCONFIG_SET_USERLAND on FS_USERLAND_MOUNT, pass
  USERNS_SETGROUPS_ALLOWED via syscall flags, bound userns_set_idmap()
  size to PAGE_SIZE, and tighten mount and pidns checks (Sashiko).

v5:
- Split standalone fd-based user and mount namespace setup ahead of core
  control object patches, and add userns_set_idmap() (Andy Lutomirski)
  plus MOVE_MOUNT_CLONE.

v4:
- Consolidate control syscalls into an anonymous-inode fd, add LSM hooks
  and bpf_lsm wiring, disallow CLONE_VM, and rewrite kselftests in
  Python (Sashiko).

v3:
- Replace MOVE_MOUNT_T_ROOTNS_ROOT with MOVE_MOUNT_T_MNTNS, add
  GET_NSFD ioctl, and support unprivileged FSCONFIG_SET_ROOTNS mount
  configuration (Andy Lutomirski, Sashiko).

v2:
- Rely on user_namespace ownership for setns() isolation and replace
  rootns_enter() with clone3() entry (Andy Lutomirski).

VERSIONS
========

v11: https://lore.kernel.org/linux-fsdevel/20261207044042.3902629-1-jarkko@kernel.org/
v10: https://lore.kernel.org/linux-fsdevel/20261205032633.1702772-1-jarkko@kernel.org/
v9: https://lore.kernel.org/linux-fsdevel/20261201031002.593830-1-jarkko@kernel.org/
v8: https://lore.kernel.org/linux-fsdevel/20261128235808.2369970-1-jarkko@kernel.org/
v7: https://lore.kernel.org/linux-fsdevel/20261122193539.3334213-1-jarkko@kernel.org/
v6: https://lore.kernel.org/linux-fsdevel/20261122011809.2667684-1-jarkko@kernel.org/
v5: https://lore.kernel.org/linux-fsdevel/20261121000844.1863324-1-jarkko@kernel.org/
v4: https://lore.kernel.org/linux-fsdevel/20261119224312.1037966-1-jarkko@kernel.org/
v3: https://lore.kernel.org/linux-fsdevel/20261118193539.240065-1-jarkko@kernel.org/
v2: https://lore.kernel.org/linux-fsdevel/20261117231352.3816603-1-jarkko@kernel.org/
v1: https://lore.kernel.org/linux-fsdevel/20261117050841.3289652-1-jarkko@kernel.org/

Cc: bpf@vger.kernel.org
Cc: containers@lists.linux.dev
Cc: linux-api@vger.kernel.org
Cc: linux-arch@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-security-module@vger.kernel.org
Cc: Aleksa Sarai <aleksa@amutable.com>
Cc: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ben Segall <bsegall@google.com>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: David Hildenbrand <david@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: David Woodhouse <dwmw2@infradead.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Emil Tsalapatis <emil@etsalapatis.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Georgia Garcia <georgia.garcia@canonical.com>
Cc: Giuseppe Scrivano <giuseppe@scrivano.org>
Cc: "Günther Noack" <gnoack@google.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: John Johansen <john.johansen@canonical.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Kees Cook <kees@kernel.org>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: KP Singh <kpsingh@kernel.org>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Lennart Poettering <lennart@poettering.net>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>
Cc: Matt Bobrowski <matt@bobrowski.net>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Michal Hocko <mhocko@suse.com>
Cc: "Mickaël Salaün" <mic@digikod.net>
Cc: Mickaël Salaün <mic@digikod.net>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Serge Hallyn <sergeh@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Song Liu <song@kernel.org>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Yonghong Song <yonghong.song@linux.dev>
Cc: Zygmunt Krynicki <zygmunt.krynicki@canonical.com>

Jarkko Sakkinen (30):
  userns: Factor out idmap validation and commit helpers
  userns: Add NS_SET_IDMAP ioctl
  mount: Add mnt_ns_get_root()
  mount: Enforce mount_too_revealing() for foreign mntns
  mount: Support MOVE_MOUNT_T_MNTNS in move_mount()
  security: Pass flags to security_move_mount()
  mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS
  apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
  userns: Factor out install_user_ns_cred()
  nsproxy: Expose create_new_namespaces()
  security: Add namespace_use hook
  landlock: Use the common namespace use hook
  security: Call namespace_free hook without a security blob
  runfd: Add core infrastructure
  runfd: Track init lifecycle via copy_process() and pid_namespace
  runfd: Add runfd() system call
  runfd: Add RUNFD_GET_NSFD ioctl
  runfd: Add RUNFD_SHARE_NSFD ioctl
  runfd: Add RUNFD_GET_EXIT_STATUS ioctl
  signal: Support run fds in pidfd_send_signal()
  fork: Support CLONE_INTO_RUNFD in clone3()
  fs: Support FSCONFIG_SET_RUNFD in fsconfig()
  proc: Implement ->set_ns() fs_context operation
  ipc/mqueue: Implement ->set_ns() fs_context operation
  security: Mediate run creation and entry
  arch: Wire up runfd() system call
  ioctl: Register the runfd ioctl range
  selftests/runfd: A model-based kselftest
  docs: Include runfd kernel-doc in the userspace API manual
  MAINTAINERS: Add entry for RUNFD

 Documentation/admin-guide/LSM/landlock.rst    |  20 +-
 Documentation/filesystems/mount_api.rst       |  34 +-
 Documentation/trace/events-landlock.rst       |   5 +-
 Documentation/userspace-api/index.rst         |   1 +
 .../userspace-api/ioctl/ioctl-number.rst      |   1 +
 Documentation/userspace-api/runfd-example.c   | 127 +++
 Documentation/userspace-api/runfd.rst         | 353 ++++++++
 MAINTAINERS                                   |  10 +
 arch/Kconfig                                  |   5 +
 arch/alpha/kernel/syscalls/syscall.tbl        |   1 +
 arch/arm/tools/syscall.tbl                    |   1 +
 arch/arm64/tools/syscall_32.tbl               |   1 +
 arch/hexagon/Kconfig                          |   1 +
 arch/hexagon/include/asm/unistd.h             |   2 -
 arch/m68k/kernel/syscalls/syscall.tbl         |   1 +
 arch/microblaze/kernel/syscalls/syscall.tbl   |   1 +
 arch/mips/kernel/syscalls/syscall_n32.tbl     |   1 +
 arch/mips/kernel/syscalls/syscall_n64.tbl     |   1 +
 arch/mips/kernel/syscalls/syscall_o32.tbl     |   1 +
 arch/parisc/kernel/syscalls/syscall.tbl       |   1 +
 arch/powerpc/kernel/syscalls/syscall.tbl      |   1 +
 arch/s390/kernel/syscalls/syscall.tbl         |   1 +
 arch/sh/Kconfig                               |   1 +
 arch/sh/include/asm/unistd.h                  |   2 -
 arch/sh/kernel/syscalls/syscall.tbl           |   1 +
 arch/sparc/kernel/syscalls/syscall.tbl        |   1 +
 arch/x86/entry/syscalls/syscall_32.tbl        |   1 +
 arch/x86/entry/syscalls/syscall_64.tbl        |   1 +
 arch/xtensa/kernel/syscalls/syscall.tbl       |   1 +
 fs/devpts/inode.c                             |  22 +-
 fs/filesystems.c                              |  15 +
 fs/fs_context.c                               |  21 +-
 fs/fs_struct.c                                |  28 +-
 fs/fsopen.c                                   | 149 +++-
 fs/internal.h                                 |   7 +-
 fs/mnt_idmapping.c                            |  19 +-
 fs/namespace.c                                | 455 ++++++++--
 fs/nsfs.c                                     |   9 +
 fs/pnode.c                                    |  39 +-
 fs/pnode.h                                    |   3 +-
 fs/proc/root.c                                |  45 +-
 fs/ramfs/inode.c                              |  11 +-
 include/linux/cred.h                          |   3 +-
 include/linux/fs.h                            |   1 +
 include/linux/fs_context.h                    |   6 +
 include/linux/fs_struct.h                     |   1 +
 include/linux/lsm_hook_defs.h                 |   9 +-
 include/linux/mnt_namespace.h                 |   2 +
 include/linux/nsfs.h                          |   1 +
 include/linux/nsproxy.h                       |   7 +-
 include/linux/pid_namespace.h                 |  14 +
 include/linux/runfd.h                         |  73 ++
 include/linux/sched/task.h                    |   8 +
 include/linux/security.h                      |  36 +-
 include/linux/syscalls.h                      |   1 +
 include/linux/user_namespace.h                |  27 +-
 include/uapi/asm-generic/unistd.h             |   6 +-
 include/uapi/linux/mount.h                    |   5 +-
 include/uapi/linux/nsfs.h                     |  49 +
 include/uapi/linux/runfd.h                    |  72 ++
 include/uapi/linux/sched.h                    |   5 +
 init/Kconfig                                  |  11 +
 ipc/mqueue.c                                  |  34 +-
 kernel/Makefile                               |   2 +
 kernel/bpf/bpf_lsm.c                          |   9 +
 kernel/cred.c                                 |  18 +-
 kernel/fork.c                                 |  88 +-
 kernel/nsproxy.c                              |  32 +-
 kernel/pid_namespace.c                        |   2 +
 kernel/runfd.c                                | 837 ++++++++++++++++++
 kernel/signal.c                               |   4 +
 kernel/sys_ni.c                               |   3 +
 kernel/time/namespace_vdso.c                  |   8 +-
 kernel/user_namespace.c                       | 465 +++++++---
 mm/shmem.c                                    |  18 +-
 scripts/syscall.tbl                           |   1 +
 security/apparmor/include/mount.h             |   2 +-
 security/apparmor/lsm.c                       |   4 +-
 security/apparmor/mount.c                     |  20 +-
 security/landlock/fs.c                        |   3 +-
 security/landlock/ns.c                        |  16 +-
 security/security.c                           |  74 +-
 security/selinux/hooks.c                      |   2 +-
 tools/include/uapi/asm-generic/unistd.h       |   6 +-
 .../perf/arch/arm/entry/syscalls/syscall.tbl  |   1 +
 .../arch/mips/entry/syscalls/syscall_n64.tbl  |   1 +
 .../arch/powerpc/entry/syscalls/syscall.tbl   |   1 +
 .../perf/arch/s390/entry/syscalls/syscall.tbl |   1 +
 tools/perf/arch/sh/entry/syscalls/syscall.tbl |   1 +
 .../arch/sparc/entry/syscalls/syscall.tbl     |   1 +
 .../arch/x86/entry/syscalls/syscall_32.tbl    |   1 +
 .../arch/x86/entry/syscalls/syscall_64.tbl    |   1 +
 .../arch/xtensa/entry/syscalls/syscall.tbl    |   1 +
 tools/scripts/syscall.tbl                     |   1 +
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/landlock/ns_test.c    |   9 +-
 tools/testing/selftests/runfd/Makefile        |   5 +
 tools/testing/selftests/runfd/config          |  15 +
 tools/testing/selftests/runfd/runfd_test.c    | 769 ++++++++++++++++
 99 files changed, 3837 insertions(+), 358 deletions(-)
 create mode 100644 Documentation/userspace-api/runfd-example.c
 create mode 100644 Documentation/userspace-api/runfd.rst
 create mode 100644 include/linux/runfd.h
 create mode 100644 include/uapi/linux/runfd.h
 create mode 100644 kernel/runfd.c
 create mode 100644 tools/testing/selftests/runfd/Makefile
 create mode 100644 tools/testing/selftests/runfd/config
 create mode 100644 tools/testing/selftests/runfd/runfd_test.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
2.47.3

