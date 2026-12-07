Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618457;
	b=pKdjTA/MwSxh1jCFGiBEL/19hXM4I32AFTb/pFZAeML4kBOLi3f4cQHzvLEVlUaHagFr
	 axANQQ39LSssJOO1mteq45K9tmT7tZyWHGSrxKqC8eTztf0Mh1LELuDBZEPZ/w7Knny+S
	 EyeoM16GG8+BhEGH5XxOFrnjr6fCMwm9pPCxm4cQsbI7gVQdayzM2kyReeZKnE8e5B/pq
	 mWRDmQVbwSLoI5NORrBmiSMXoZ22CDVNloNpoomrgHAtQciJ/bG9TX/PQNm70dGP+7nDc
	 NfQTMuswMXtDFuIM/DE2JP1ROw3rDzSsPibTN+Bo/SowAzTyqzKg7NVb5a83P6n2S1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+VPAYwBR8A/Lfz76650+thyvd2caq400mT6UWTlmnqk=;
	b=wmAaHyeQPg75et+q3jKPqPh+W1vybf18BLtQM8b1g4/aU4MDk5NGazHZJejOUlZ+02xh
	 5+XZAhHYvYmLcw8r5k22p/DkzbY6nYwNCIDrq5eXTr3hlaUA3A2VY0lGZe4HYd5hxaT9F
	 yz3sypQbps1m38SIZmA5dVfYn9P9liofMBO6KASi74edmRdx/n1LbH9V+t1WHX9/a1LbF
	 ngcbUdvSvOHvhQbQ4t6d/UqxTE2B9+2h+lvkgVMoTk4oPRzsbXieKaUQTzzqQgWZiKsVd
	 OSbD6V9DrcOl+hW1+jWHiU/2BFapun2G54V2IiSvf6n9a6yQxIwmkldtCLvkEgImzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQZqza+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 903C4606A31D;
	Mon,  7 Dec 2026 04:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQZqza+T
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4FC041F0093B;
	Mon,  7 Dec 2026 04:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618457;
	bh=+VPAYwBR8A/Lfz76650+thyvd2caq400mT6UWTlmnqk=;
	h=From:To:Cc:Subject:Date;
	b=oQZqza+THz34FfizrhxW6Jl0+8kwUA1n214DD0lUa/5Od8ctNl67WMD2b/XwKEMOE
	 nwa6ae185VUj3yEbVJYcApI79MkLz0oY4aZdocnJ8gUZDQvvh2Xt9jY6QcZ6b6zsOO
	 8GNteDKvzpHuQzl1eRMLGGyrSiLGu6v//judzw7sB8aw9h6YPdGsP+frJHS1vvu1A4
	 k1wjK2ZPcSzTjPOAKgyliMALHavI3GRCju+tbS1PJRTbme2KqPCsp4B399C2nT7te5
	 1TMeq5c+yuv4zPoo7M7y2G4oNGdC+P2H5VnSNlF7o/Um0O2dwRZ715ONwAeWUdlWVV
	 R7JBPkvxZ4IBA==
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
Subject: [RFC PATCH v11 00/29] runfd: Staged namespace execution
Date: Mon,  7 Dec 2026 06:40:13 +0200
Message-ID: <20261207044042.3902629-1-jarkko@kernel.org>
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

OVERVIEW
========

Earlier work, David Howells' container objects [1] and more recently
Cells [9], models the container itself as a kernel object. This series
looks at the same problem from the launch side: how one execution is
prepared and started, and what is guaranteed while that happens. Both
views have merit, and they may well end up complementing each other.

My own starting point was SGX, where it helps to separate preparing a
payload from launching it. runfd applies the same idea to namespaces: it
describes one run, from setup to the exit of its init, rather than the
container as a whole.

runfd does not sit inside an existing subsystem. It only calls into
namespaces, mounts and process creation, or is called back by them, so it
leaves their design and policy decisions where they are.

MOTIVATION
==========

Setting up a container today means changing the state of a process that
is already running inside the new namespaces. That makes the setup harder
to reason about and to secure.

The primitives for namespaces, credentials, and mounts were designed to be
invoked from inside the process being isolated, one step at a time.

Container runtimes and sandboxes (runc, systemd-nspawn, bubblewrap, etc.)
work around this with short-lived helper processes, which they coordinate
over pipes or socket pairs.

While a helper waits, the parent process performs the setup steps:

1. Writes /proc/<pid>/uid_map and /proc/<pid>/gid_map.
2. Clones the host's mount table, then tears it down again with
   pivot_root(), and forks once more before PID 1 can call execve().

   runc is a harder case, because the Go runtime is always multi-threaded.
   That rules out calling unshare(CLONE_NEWUSER | CLONE_NEWNS) or
   setns(CLONE_NEWUSER) directly from Go, so runc relies on a C
   trampoline.

In other words, the environment is assembled while the process that will
run in it already exists, and the current syscall API offers no simple way
to do it beforehand.

This also complicates authenticated measurement: a measurement of one
setup step does not describe the final environment.

APPROACH
========

If the difficulty is that an isolated process has to set up its own
environment from the inside while already running, one alternative is to
invert the sequence: build the execution environment from the outside
while it is still inert, and start a process only once setup is complete.

Building on David Howells' earlier work [1], this series introduces runfd:
an anonymous-inode control descriptor that splits namespace setup and
process execution into distinct build and live phases. The kernel provides
the launch mechanism for one container run, not a container model. OCI
runtimes still decide what to run and how to configure it.

Calling runfd() allocates a fresh user namespace together with a detached
set of mount, PID, UTS, IPC, network, cgroup, and (where enabled) time
namespaces. The mount namespace starts empty (CLONE_EMPTY_MNTNS) rather
than cloning the caller's mount table, and no task exists inside any of the
new namespaces during the build phase (RUNFD_NEW).

Because the caller's own credentials, root directory, and thread group are
never mutated during construction, even a multi-threaded runtime such as Go
can drive the entire setup directly over file descriptors without helper
processes or C trampolines. Rather than introducing a parallel namespace
API, runfd plugs into existing descriptor-based syscalls for ID mapping,
filesystem configuration, mount placement, process creation, waiting, and
signaling.

SOLUTION
========

The standalone primitives at the front of the series (patches 01-08) make
both user namespaces and mount namespaces configurable via nsfs file
descriptors without a paused child task. They do not depend on runfd and
also work for mounting into a running container without entering it.
Patches 09-13 prepare credentials, nsproxy and the LSM namespace hooks,
and patches 14-29 tie everything together around the run lifecycle.

The snippets below omit error handling. The run states, the rules and
errors of each syscall for a run, and a complete runnable example are in
Documentation/userspace-api/runfd.rst.

1. Allocating namespaces and programming ID maps
------------------------------------------------

A manager begins by calling runfd(), which returns a close-on-exec
control descriptor in RUNFD_NEW. RUNFD_AUTOKILL, the only creation flag,
kills init on final close. While in this build phase, the manager can
substitute existing cgroup, IPC, UTS, network, or time namespaces with
RUNFD_SHARE_NSFD, or obtain nsfs descriptors for member namespaces with
RUNFD_GET_NSFD.

Instead of formatting text into /proc/<pid>/uid_map and gid_map while a
helper blocks on a pipe, the NS_SET_IDMAP ioctl installs UID, GID, and
project ID extents on the user namespace descriptor, validating all
requested maps before installing any. The caller
can request USERNS_SETGROUPS_ALLOWED when installing a GID map:

    run_fd = runfd(RUNFD_AUTOKILL);
    userns_fd = ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWUSER);
    mntns_fd  = ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWNS);

    struct userns_idmap_extent ext = {
            .first = 0,
            .lower_first = 1000,
            .count = 1,
    };
    struct userns_idmap map = {
            .nr_uid_extents = 1,
            .nr_gid_extents = 1,
            .uid_extents = (__u64)(uintptr_t)&ext,
            .gid_extents = (__u64)(uintptr_t)&ext,
    };

    ioctl(userns_fd, NS_SET_IDMAP, &map);

Parent ID ranges are authorized against the ioctl caller, allowing an
unprivileged runtime to pass userns_fd over SCM_RIGHTS to a privileged
mapping helper without keeping an embryonic child alive.

2. Assembling the mount tree without pivot_root()
-------------------------------------------------

With ID mappings in place, superblocks can be instantiated directly inside
the run's user, network, PID (proc), and IPC (mqueue) namespaces by
binding a mount-API context via FSCONFIG_SET_RUNFD before any parameters.
Filesystems opt into unprivileged delegation with FS_RUNFD_MOUNT (tmpfs,
ramfs, devpts, proc, and mqueue) or FS_USERNS_DELEGATABLE.

To populate the empty mount namespace without entering it, move_mount()
learns two flags: MOVE_MOUNT_T_MNTNS resolves to_dfd as a mount namespace
descriptor (attaching "/" onto its nullfs root once, and resolving
relative paths beneath that root thereafter), and MOVE_MOUNT_CLONE
recursively bind-clones a source tree without requiring OPEN_TREE_CLONE or
CAP_SYS_ADMIN in the caller's mount namespace. CAP_SYS_ADMIN is checked
in the target mount namespace's owning user namespace:

    fs_fd = fsopen("tmpfs", FSOPEN_CLOEXEC);
    fsconfig(fs_fd, FSCONFIG_SET_RUNFD, NULL, NULL, run_fd);
    fsconfig(fs_fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0);
    root_fd = fsmount(fs_fd, FSMOUNT_CLOEXEC, 0);

    mkdirat(root_fd, "usr", 0755);
    move_mount(root_fd, "", mntns_fd, "/",
               MOVE_MOUNT_F_EMPTY_PATH | MOVE_MOUNT_T_MNTNS);
    move_mount(AT_FDCWD, "/usr", mntns_fd, "usr",
               MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE);

Mounts crossing user namespace boundaries are locked with MNT_LOCKED, and
AppArmor mediates MOVE_MOUNT_CLONE as MS_BIND | MS_REC. The same
MOVE_MOUNT_T_MNTNS path remains available after boot for live mount
hotplug, which workloads can observe via fanotify(FAN_MNT_ATTACH) and
statmount().

3. Spawning PID 1 and supervising the lifecycle
-----------------------------------------------

Once "/" has been installed, clone3() with CLONE_INTO_RUNFD spawns the
first child directly into the configured environment as PID 1,
transitioning the descriptor from RUNFD_NEW through RUNFD_STARTING to
RUNFD_RUNNING; a failed first fork restores RUNFD_NEW. clone3() is kept
because it creates PID 1 directly in the prepared namespaces and root,
without adding a separate task configuration and start API:

    struct clone_args args = {
            .flags = CLONE_INTO_RUNFD,
            .exit_signal = SIGCHLD,
            .runfd = run_fd,
    };

    pid = clone3(&args, sizeof(args));
    if (pid == 0)
            execve("/sbin/init", argv, envp);

    waitid(P_RUNFD, run_fd, &info, WEXITED);
    waitpid(pid, &status, 0);

Subsequent CLONE_INTO_RUNFD calls join the running PID namespace directly
for management or diagnostic sessions. To prevent half-transitioned task
state, the only companion flags accepted are CLONE_VFORK, CLONE_PIDFD,
CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP, CLONE_CLEAR_SIGHAND,
CLONE_INTO_CGROUP and CLONE_NNP; when the caller originates outside the
target user namespace, exec_state->user_ns stays anchored in that outer
namespace with dumpability reset to suid_dumpable until execve(), blocking
member tasks from tracing the child or reading /proc/<pid>/{exe,mem,fd}.

At runtime, pidfd_send_signal() checks each member thread group separately,
so success can mean partial delivery. poll() reports EPOLLHUP once PID 1
exits and the PID namespace is reaped (RUNFD_DEAD), and waitid(P_RUNFD)
reads init's exit status without consuming it, so the parent still reaps
init. Parents outside the run must reap later children without first
waiting for teardown, or use CLONE_AUTOREAP for them.

LSM mediation uses runfd_alloc and runfd_clone, both available as
sleepable BPF LSM hooks. The common namespace_use hook covers sharing and
entry for namespaces the caller has not joined, including Landlock
restrictions. Signal delivery uses the existing task_kill hook for each
recipient.

RETROFITTING AN EXISTING RUNTIME
================================

I used Debian VMs for testing as it is interesting to see the behaviour
in a stock Linux distribution.

An existing namespace manager already knows which IDs to map, where to put
mounts, and what to execute. runfd changes only how it does the setup: the
manager prepares one run from the outside, then starts PID 1. A new
runtime is an option, not a prerequisite.

I tested the same rootless bubblewrap binary [3] in two x86-64 QEMU/KVM
guests, as UID/GID 1000 with no effective capabilities. On a runfd kernel
and on a stock kernel without runfd, it mounted procfs and ran the same
shell command successfully:

    bwrap --unshare-user --unshare-pid --ro-bind /bin /bin \
        --ro-bind /lib /lib --ro-bind /lib64 /lib64 --proc /proc \
        /bin/sh -ec 'test -r /proc/self/status; echo bubblewrap-guest'

On runfd, bubblewrap assembled the mount tree from the outside with
fsopen(), FSCONFIG_SET_RUNFD, fsmount() and MOVE_MOUNT_T_MNTNS. The trace
shows no uid_map, setgroups or gid_map opens and no namespace setup child:
one clone3(CLONE_INTO_RUNFD) creates bubblewrap's PID 1, then one fork
runs the payload. This port still holds PID 1 behind a socket until the
remaining mount operations finish. On stock, the runfd probe returned
ENOSYS; one namespace setup child opened uid_map, setgroups and gid_map,
issued legacy mount calls and pivoted twice, then forked the payload. The
total child count was the same for this workload; what changed was where
setup ran. This is a setup-path comparison, not a latency claim.

RELATION TO CELLS
=================

Cells [9] proposes a container as one kernel object. runfd is smaller in
scope: a managed clone3() for one execution, with an allowlist of
namespaces shared with the host. I built a proof of concept on the Cells
patches up to PIDFD_EMPTY [10]. PIDNS_EMPTY alone only places a process in
a PID namespace; it still needs a call that creates the process, joins the
rest of the run and starts it on the prepared root. Either clone3() is
extended or a new kind of object is added.

The two need not compete. A primitive like runfd covers existing runtimes
that already use namespaces, and a container object like Cells could build
on it for software written for new capabilities.

EARLIER VFS REVIEW
==================

Al Viro noted that an empty mount namespace breaks assumptions about never
reaching its absolute root [7]. This series uses mainline's nullfs-rooted
CLONE_EMPTY_MNTNS. The special destination "/" is covered once; later paths
are resolved relative to the live root with LOOKUP_IN_ROOT. That lookup is
not performed under namespace_lock(). The attach path takes the mountpoint
and namespace locks, rechecks that the destination is in the target mount
namespace and rejects aliases of its root.

Viro also asked how cross-namespace mounting fits attach_recursive_mnt()
and its security rules [8]. The operation checks CAP_SYS_ADMIN in the user
namespace owning the target mount namespace, applies mount_too_revealing()
to foreign mounts, checks nsfs loops against the destination, and passes
flags to security_move_mount(). AppArmor treats MOVE_MOUNT_CLONE as a
recursive bind. attach_recursive_mnt() runs under namespace_lock(), takes
mount_lock for the commit, and locks foreign copies there, including
MNT_LOCKED on a foreign root when it has no expiry-list entry. This is
separate from the path lookup and its confinement.

RESOURCES
=========

[1] https://lwn.net/Articles/780364/
[2] https://github.com/jarkkojs/systemd/tree/main
[3] https://github.com/jarkkojs/bubblewrap/tree/main
[4] https://github.com/jarkkojs/podman/tree/main
[5] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/ucells.git/
[6] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/
[7] https://lore.kernel.org/all/20190217001152.GR2217@ZenIV.linux.org.uk/
[8] https://lore.kernel.org/all/20190217001440.GS2217@ZenIV.linux.org.uk/
[9] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com/
[10] https://lore.kernel.org/all/axYge9SX8wyIr1Bn@kernel.org/

CHANGES
=======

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

Jarkko Sakkinen (29):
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
  exit: Support P_RUNFD in waitid()
  signal: Support run fds in pidfd_send_signal()
  fork: Support CLONE_INTO_RUNFD in clone3()
  fs: Support FSCONFIG_SET_RUNFD in fsconfig()
  proc: Implement ->set_ns() fs_context operation
  ipc/mqueue: Implement ->set_ns() fs_context operation
  security: Mediate run creation and entry
  arch: Wire up runfd() system call
  ioctl: Register the runfd ioctl range
  docs: Include runfd kernel-doc in the userspace API manual
  MAINTAINERS: Add entry for RUNFD

 Documentation/filesystems/mount_api.rst       |  34 +-
 Documentation/userspace-api/index.rst         |   1 +
 .../userspace-api/ioctl/ioctl-number.rst      |   1 +
 Documentation/userspace-api/runfd-example.c   | 128 +++
 Documentation/userspace-api/runfd.rst         | 336 +++++++
 MAINTAINERS                                   |  10 +
 arch/alpha/kernel/syscalls/syscall.tbl        |   1 +
 arch/arm/tools/syscall.tbl                    |   1 +
 arch/arm64/tools/syscall_32.tbl               |   1 +
 arch/m68k/kernel/syscalls/syscall.tbl         |   1 +
 arch/microblaze/kernel/syscalls/syscall.tbl   |   1 +
 arch/mips/kernel/syscalls/syscall_n32.tbl     |   1 +
 arch/mips/kernel/syscalls/syscall_n64.tbl     |   1 +
 arch/mips/kernel/syscalls/syscall_o32.tbl     |   1 +
 arch/parisc/kernel/syscalls/syscall.tbl       |   1 +
 arch/powerpc/kernel/syscalls/syscall.tbl      |   1 +
 arch/s390/kernel/syscalls/syscall.tbl         |   1 +
 arch/sh/kernel/syscalls/syscall.tbl           |   1 +
 arch/sparc/kernel/syscalls/syscall.tbl        |   1 +
 arch/x86/entry/syscalls/syscall_32.tbl        |   1 +
 arch/x86/entry/syscalls/syscall_64.tbl        |   1 +
 arch/xtensa/kernel/syscalls/syscall.tbl       |   1 +
 fs/devpts/inode.c                             |  22 +-
 fs/filesystems.c                              |  15 +
 fs/fs_context.c                               |  21 +-
 fs/fsopen.c                                   | 125 ++-
 fs/internal.h                                 |   7 +-
 fs/namespace.c                                | 391 ++++++--
 fs/nsfs.c                                     |   9 +
 fs/pnode.c                                    |  39 +-
 fs/pnode.h                                    |   3 +-
 fs/proc/root.c                                |  38 +-
 fs/ramfs/inode.c                              |   2 +-
 include/linux/cred.h                          |   3 +-
 include/linux/fs.h                            |   1 +
 include/linux/fs_context.h                    |   6 +
 include/linux/lsm_hook_defs.h                 |   8 +-
 include/linux/mnt_namespace.h                 |   2 +
 include/linux/nsfs.h                          |   1 +
 include/linux/nsproxy.h                       |   7 +-
 include/linux/pid_namespace.h                 |  14 +
 include/linux/runfd.h                         |  79 ++
 include/linux/sched/task.h                    |   8 +
 include/linux/security.h                      |  31 +-
 include/linux/syscalls.h                      |   1 +
 include/linux/user_namespace.h                |  22 +-
 include/uapi/asm-generic/unistd.h             |   6 +-
 include/uapi/linux/mount.h                    |   5 +-
 include/uapi/linux/nsfs.h                     |  49 +
 include/uapi/linux/runfd.h                    |  56 ++
 include/uapi/linux/sched.h                    |   5 +
 include/uapi/linux/wait.h                     |   1 +
 init/Kconfig                                  |  10 +
 ipc/mqueue.c                                  |  26 +-
 kernel/Makefile                               |   2 +
 kernel/bpf/bpf_lsm.c                          |   8 +
 kernel/cred.c                                 |  19 +-
 kernel/exit.c                                 |   4 +
 kernel/fork.c                                 |  85 +-
 kernel/nsproxy.c                              |  14 +-
 kernel/pid_namespace.c                        |   2 +
 kernel/runfd.c                                | 880 ++++++++++++++++++
 kernel/signal.c                               |   4 +
 kernel/sys_ni.c                               |   3 +
 kernel/user_namespace.c                       | 440 ++++++---
 mm/shmem.c                                    |   5 +-
 scripts/syscall.tbl                           |   1 +
 security/apparmor/include/mount.h             |   2 +-
 security/apparmor/lsm.c                       |   4 +-
 security/apparmor/mount.c                     |  20 +-
 security/landlock/fs.c                        |   3 +-
 security/landlock/ns.c                        |  14 +-
 security/security.c                           |  60 +-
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
 tools/testing/selftests/landlock/ns_test.c    |   7 +-
 86 files changed, 2870 insertions(+), 264 deletions(-)
 create mode 100644 Documentation/userspace-api/runfd-example.c
 create mode 100644 Documentation/userspace-api/runfd.rst
 create mode 100644 include/linux/runfd.h
 create mode 100644 include/uapi/linux/runfd.h
 create mode 100644 kernel/runfd.c


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
--
2.47.3

