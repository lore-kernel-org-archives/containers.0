Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033468;
	b=TmWMQVilpGV9jdh6cVcPUuBM0Df+sz8A2qndWk0l1Ot8QQ3JuuLZjPR42bOsw8toZuon
	 0Q8dyIBceSrM5jbRqaWsFMRYoRjxDw7dJC1PXpOsHZNSrZhYgcNYKqLkuJf+gazTJPp95
	 0Fgi0qJgtZDYq405RCLPh45aYrRnT4M5wcX30r2WwAjGQqm4Mp4kp79il3C5GaxJAEGpG
	 e5b/zDLgYBSwywqU27OtV6+1BH9K9vWREvEM78ItVesCtuHvwzu2XNpDN/lsciHG+rVor
	 ZUhQGie+TGSYqlSimBaDkK7YNMVzvE8h6aOjNUu81RJpmQR7PeaqVnfVDE3L7pa5QHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033468;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zAgG/+yspsokeAfWiv2bYM5arPE+3xOuj36WClXPxpI=;
	b=ebYDr8M0kIBNCpeOXMOZ9idLmFbPq+bJzLGodMTx3g9rmefrdG7iJo1XaXM9uGQNRemV
	 QvMJZzmA68gK3qtuN5scu7LfG/pp0MqekfFW+ICJufrwgmLmMEmxk1hBBLjrKSt7yFFYD
	 xTYhm3y15oYbdR2WyPTffVA3tFGIukDQy6cCYqiSthkAxbXIUK0BwJbHiZgkFbZaVlLkX
	 v+z/3NG3VXIAr9a93HH0ceDb98IPuNShEKwmyv6SMHuVzB9M3FixoTArS1qFXo9pyVPlx
	 g8N/c+H9PGl+pRRjTDQ+Dw+K9EKv05U4D8lOvTOmnfYe2aILV1TTOSNNEIiB9w7G1Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YzQyjGV/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C739C606A320;
	Mon, 30 Nov 2026 10:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzQyjGV/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 69FEB1F00934;
	Mon, 30 Nov 2026 10:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033467;
	bh=zAgG/+yspsokeAfWiv2bYM5arPE+3xOuj36WClXPxpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YzQyjGV/d94RasbwJKgzxbULUjRFtkiFzfnjfA/6AhU9674Q0yv6Riqy/WsKzomR+
	 L9tmzXwJtZQ8HzQd1oEsXE/UgrkWzFogqkheUQo7sXdI+wLF/BzrlakaXJUcrCBDO2
	 KXvnac24OyXJh5z8T5KQ9FrUlN1WUY1DeRjAk4NZnVEeirh0W9iJLA87nxGz91EB5c
	 hXNvE3aTm+t2QqUWcAF3DzOPqjo+O/lL3Fzc2rhWzWGl3zgtBqSNNdo04Ri9oSdcYi
	 Kzy086/CmfrwygTjvE9uIx16GTyDLjzL3EdLLcvhv/z8d5Bge4udaeyg5cM3JJU1vX
	 gJYK3nFNEHTGQ==
Date: Mon, 30 Nov 2026 12:11:03 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v8 28/29] selftests/userland: Add userland test suite
Message-ID: <aw1Ltw6fvcuDX2sq@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-29-jarkko@kernel.org>
 <awzSm7-0rV-fR9bx@kernel.org>
 <awzh6QL5y30wmTHr@kernel.org>
 <aw0cgk4LT71qxZj1@kernel.org>
 <aw0fSTHHo9vMYyEH@kernel.org>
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
In-Reply-To: <aw0fSTHHo9vMYyEH@kernel.org>

On Mon, Nov 30, 2026 at 09:01:34AM +0200, Jarkko Sakkinen wrote:
> On Mon, Nov 30, 2026 at 08:49:42AM +0200, Jarkko Sakkinen wrote:
> > On Mon, Nov 30, 2026 at 04:39:42AM +0200, Jarkko Sakkinen wrote:
> > > On Mon, Nov 30, 2026 at 03:34:23AM +0200, Jarkko Sakkinen wrote:
> > > > On Sun, Nov 29, 2026 at 01:58:07AM +0200, Jarkko Sakkinen wrote:
> > > > > Verify the userland_open() control object, namespace sharing,
> > > > > mount-namespace configuration, waitid(P_USERLAND), pidfd_send_signal(),
> > > > > and userns_set_idmap() uAPI and security invariants across privileged,
> > > > > unprivileged, SCM_RIGHTS delegation, and edge-case scenarios.
> > > > > 
> > > > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > > > 
> > > > 
> > > > At https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/:
> > > > 
> > > > 	$ make
> > > > 	  make help                 Show this help
> > > > 	  make list                 List available defconfigs
> > > > 	  make download             Prime the download cache
> > > > 	  make sdk                  Build and cache SDK toolchains
> > > > 	  make configure            Force <BOARD> configuration
> > > > 	  make savedefconfig        Save minimal <BOARD> defconfig
> > > > 	  make linux-update-defconfig Save minimal <BOARD> kernel defconfig
> > > > 	  make build                Incrementally build <BOARD> (FORCE=1 to run again)
> > > > 	  make userland             Build <BOARD> with userland trees (FORCE=1 to run again)
> > > > 	  make ssh                  Open an SSH session to <BOARD>
> > > > 	  make burn                 Write existing image to DEVICE (does not build)
> > > > 	  make clean                Remove build artifacts
> > > > 	  make clean-sdk            Remove cached SDK toolchains
> > > > 	  make lint                 Run linters
> > > > 
> > > > "userland" target builds a a hybrid ISO containing a bootc/composefs
> > > > based OS build, and having Userland-patched Linux, SystemD, Bubblewrap
> > > > and Podman. My kernel testing suite has developed into  a Silverblue'ish
> > > > environment because I needed something like that for testing lockdown
> > > > hibernate patches.
> > > > 
> > > > Here's virsh hosted "tpmdd_amd64.iso" built with "make userland
> > > > BOARD=tpmdd_amd64" running the kselftest:
> > > > 
> > > > 	TAP version 13
> > > > 	1..1
> > > > 	kselftest: Running tests in userland
> > > > 	# timeout set to 45
> > > > 	# selftests: userland: test_smoke.sh
> > > > 	# TAP version 13
> > > > 	# 1..17
> > > > 	# ok 1 UserlandUapiTest.test_cell_broadcast_kill
> > > > 	# ok 2 UserlandUapiTest.test_cell_lifecycle_exec_and_hot_mount
> > > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > > 	# ok 4 UserlandUapiTest.test_concurrent_bootstrap
> > > > 	# ok 5 UserlandUapiTest.test_create_flags
> > > > 	# ok 6 UserlandUapiTest.test_get_nsfd
> > > > 	# # UserlandUapiTest.test_landlock_namespace_use: Landlock not enabled
> > > > 	# ok 7 UserlandUapiTest.test_landlock_namespace_use # SKIP
> > > > 	# ok 8 UserlandUapiTest.test_mount_and_fsconfig_validation
> > > > 	# ok 9 UserlandUapiTest.test_pivot_root_and_standalone_mntns_hot_mount
> > > > 	# ok 10 UserlandUapiTest.test_proc_submount_and_nested_namespaces
> > > > 	# ok 11 UserlandUapiTest.test_send_signal_and_kill_on_close
> > > > 	# ok 12 UserlandUapiTest.test_setns_owner_vs_foreign
> > > > 	# ok 13 UserlandUapiTest.test_share_nsfd
> > > > 	# ok 14 UserlandUapiTest.test_unprivileged_without_entering_userns
> > > > 	# ok 15 UserlandUapiTest.test_userns_set_idmap
> > > > 	# ok 16 UserlandUapiTest.test_userns_set_idmap_delegation
> > > > 	# ok 17 UserlandUapiTest.test_wait_poll_and_clone_dead
> > > > 	# # 1 skipped test(s) detected. Consider enabling relevant config options to improve coverage.
> > > > 	# # Totals: pass:16 fail:0 xfail:0 xpass:0 skip:1 error:0
> > > > 	ok 1 selftests: userland: test_smoke.sh
> > > > 	# Totals: pass:1 fail:0 xfail:0 xpass:0 skip:0 error:0
> > > > 
> > > > Yes, I should "CONFIG_LANDLOCK=y". It's the next thing on the list.
> > > > 
> > > > Generally I plan to make it model based stochastic test with seed
> > > > printed at start so that failures can be replayed.
> > > > 
> > > > I've used model based testing lately very successfully in my Landstrip
> > > > stateless parametric agent sandbox (compatible with Anthtropic's policy
> > > > format): https://github.com/landstrip/landstrip
> > > > 
> > > > It feels like right way to go so that the syscall interface can be
> > > > actually stressed.
> > > 
> > > It's also "crypto-ready" architecture. I.e. given that entities are
> > > inspired by confidential computing workloads, there's a clean staging
> > > phase, and that provides integration points for having cryptograhic
> > > measurement, if that is ever wanted. Obviously, that would be still
> > > non-trivial problem but architecture is doing best effort on helping
> > > to resolve it.
> > 
> > This could be useful actually in lockdown-hibernate. It could have
> > more zeroing host OS state mode as long as boostrap can decrypt
> > the container after powering up back from S4.
> > 
> > Unconsidered idea, and partly off-topic but had to write this down
> > as lockdown-hibernate is active review process.
> > 
> > I.e., possibly in addition to PCR 5 trampoline, it should have
> > "container mode".
> 
> In container-S4-wakeup the same trampoline would be used but I'm
> thinking could you only sign a critical portion of the RAM and
> forget rest and wake up rest of the state from a container.
> 
> Might be a bad idea but highlights how important it would be for a
> container abstraction to be relatively opaque object so that other
> things like authentication and power management have also room for
> consideration.
> 
> I think where the design is going wrong all the time is to consider this
> as Linux namespaces feature while container is actually more like "soft
> arch" and the feature that I've been doing can be imagined as "soft
> kexec".

I have now rudimentary model-based test. Initially it just generates a
test case per category but before I push this I'll make it generate a
bunch of test cases per category; each randomized per run.

I also pixel-perfected Cells-emulator quite a lot and it is much more
comparable than the one in this patch set. These obviously exercise
also kselftest/cells/userland stack. The test is now in fact in good
shape enough that it would be easy to to make it even cross patch
set compatible.

Example output:

	TAP version 13
	1..1
	# timeout set to 120
	# selftests: userland: test_smoke.sh
	# TAP version 13
	# 1..6
	# # seed 0xdeac25bb4153280d (replay: USERLAND_SEED=0xdeac25bb4153280d)
	# ok 1 reproduce 
	# ok 2 lifecycle 
	# ok 3 idmap 
	# ok 4 mounts 
	# ok 5 cells 
	# # landlock: Landlock not enabled
	# ok 6 landlock # SKIP
	# # 1 skipped test(s) detected. Consider enabling relevant config options to improve coverage.
	# # Totals: pass:5 fail:0 xfail:0 xpass:0 skip:1 error:0
	ok 1 selftests: userland: test_smoke.sh
	# Totals: pass:1 fail:0 xfail:0 xpass:0 skip:0 error:0

Yep, it's again landlock ;-)

Br, Jarkko
